require 'spec_helper'
require 'excon'
require 'support/mock_maileon'
require 'maileon_ruby3/transaction'

describe MaileonRuby3::Transaction do

  context 'test' do
    it 'creates user' do
      @transaction = MaileonRuby3::Transaction.new(apikey: '006b7e49-3755-48a2-8240-84dff4b37419', email: 'mail+test2@florianjaeckel.de', debug: true)
      @transaction.type = 3
      @transaction.add_content_var(key: "token", value: "yHvx7pM_YCR-LzcjxoVK")
      @transaction.add_content_var(key: "userid", value: 4712)
      @transaction.add_content_var(key: "username", value: "skurrilo3")
      @transaction.add_content_var(key: "nl_junior", value: false )
      @transaction.add_content_var(key: "nl_vorablesen", value: true )
      @transaction.create
    end
  end
end