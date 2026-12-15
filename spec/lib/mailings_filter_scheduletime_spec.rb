require 'spec_helper'
require 'excon'
require 'support/mock_maileon'
require 'maileon_ruby3/mailings_filter_scheduletime'

describe MaileonRuby3::MailingsFilterScheduletime do
  context 'schedule' do
    it 'get array response' do
      schedules = MaileonRuby3::MailingsFilterScheduletime.new(apikey: '006b7e49-3755-48a2-8240-84dff4b37419')
      response = schedules.get(schedule_time: DateTime.now - 90)
      expect(response.class).to eq(Array)
      expect(response.count()).to gt(0)
    end

  end
end