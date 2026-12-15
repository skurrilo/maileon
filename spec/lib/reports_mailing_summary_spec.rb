require 'spec_helper'
require 'excon'
require 'support/mock_maileon'
require 'maileon_ruby3/reports_mailing_summary'

describe MaileonRuby3::ReportsMailingSummary do
  context 'summary' do
    it 'get summary' do
      summary = MaileonRuby3::ReportsMailingSummary.new(apikey: '006b7e49-3755-48a2-8240-84dff4b37419')
      response = summary.get(mailing_id: 360)
      expect(response.class).to eq(Array)
      expect(response.count()).to gt(0)
    end

  end
end