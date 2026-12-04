require 'erb'

module VpsbClient
  module Api
    class GetPlan < GetRequest
      def initialize(http_client, hoster_id, plan_permalink)
        super(http_client)
        @hoster_id = hoster_id
        @plan_permalink = plan_permalink
      end

      def url_path
        "/api/hoster/#{ERB::Util.url_encode(@hoster_id.to_s)}/plans/#{ERB::Util.url_encode(@plan_permalink)}"
      end

      def self.item_id(http_response)
        http_response.parsed_response['id']
      end
    end
  end
end
