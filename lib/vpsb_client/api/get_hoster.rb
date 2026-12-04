require 'erb'

module VpsbClient
  module Api
    class GetHoster < GetRequest
      def initialize(http_client, hoster)
        super(http_client)
        @hoster = hoster
      end

      def url_path
        "/api/hosters/#{ERB::Util.url_encode(@hoster.to_s)}"
      end

      def self.hoster_id(http_response)
        http_response.parsed_response['id']
      end
    end
  end
end
