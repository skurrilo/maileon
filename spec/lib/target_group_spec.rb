require 'spec_helper'
require 'excon'
require 'support/mock_maileon'
require 'maileon_ruby3/target_group'
require 'maileon_ruby3/contact_filter'

describe MaileonRuby3::Transaction do

  context 'test' do
    it 'creates user' do
      @target = MaileonRuby3::TargetGroup.new(apikey: '006b7e49-3755-48a2-8240-84dff4b37419', debug: true)
      r = @target.get_all
      rf = r[0]
      @cf = MaileonRuby3::ContactFilter.new(apikey: '006b7e49-3755-48a2-8240-84dff4b37419', id: rf[:id], debug: true)
      c = @cf.get
      puts c.to_json

    end
  end
end