class Api::MatchesController < ApplicationController
  before_action :set_match, only: %i[ show update destroy ]

  # GET /matches
  def index
    @matches = Match.all

    render json: @matches
  end

  # GET /matches/1
  def show
    render json: @match
  end

  # POST /matches
  def create
    @match = Match.new(match_params)

    if @match.save
      render json: @match, status: :created, location: api_match_url(@match)
    else
      render json: @match.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /matches/1
  def update
    if @match.update(match_params)
      render json: @match
    else
      render json: @match.errors, status: :unprocessable_content
    end
  end

  # find Match by id and show event data

  def events
    match = Match.find(params[:id])
    events = match.events.includes(:player)

    render json: events.as_json(
      include: {
        player: { only: [ :id, :name, :position ] }
      },
      only: [ :id, :event_type, :minute ]
    )
  end

  # DELETE /matches/1
  def destroy
    @match.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_match
      @match = Match.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def match_params
      params.expect(match: [ :title, :match_date ])
    end
end
