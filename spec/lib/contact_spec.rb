require 'spec_helper'
require 'excon'
require 'support/mock_maileon'
require 'maileon_ruby3/contact'

describe MaileonRuby3::Contact do
  context 'initialize' do
    it { expect { MaileonRuby3::Contact.new }.to raise_error(ArgumentError)}
  end

  context 'email' do
    it 'returns correct email' do
      @contact = MaileonRuby3::Contact.new(apikey: '006b7e49-3755-48a2-8240-84dff4b37419', email: 'mail@example.com')
      expect(@contact.email).to eq('mail@example.com')
    end
  end

  context 'standard fields' do
    before do
      @contact = MaileonRuby3::Contact.new(apikey: '006b7e49-3755-48a2-8240-84dff4b37419', email: 'mail@example.com')
    end

    it 'returns nil' do
      expect(@contact.firstname).to be_nil
    end

    it 'has all standard fields' do
      expect(@contact.address).to be_nil
      expect(@contact.birthday).to be_nil
      expect(@contact.city).to be_nil
      expect(@contact.country).to be_nil
      expect(@contact.external_id).to be_nil
      expect(@contact.firstname).to be_nil
      expect(@contact.gender).to be_nil
      expect(@contact.hnr).to be_nil
      expect(@contact.lastname).to be_nil
      expect(@contact.locale).to be_nil
      expect(@contact.organisation).to be_nil
      expect(@contact.region).to be_nil
      expect(@contact.salutation).to be_nil
      expect(@contact.state).to be_nil
      expect(@contact.title).to be_nil
      expect(@contact.zip).to be_nil

      expect(@contact.get_body.to_json).to eq("{\"custom_fields\":{},\"standard_fields\":{}}")
    end

    it 'returns standard fields values' do
      @contact.address = 'Example Street'
      @contact.birthday = '01.01.1970'
      @contact.city = 'Example Creek'
      @contact.country = 'US'
      @contact.external_id = '123'
      @contact.firstname = 'Jane'
      @contact.gender = 'Mrs.'
      @contact.hnr = '1234'
      @contact.lastname = 'Doe'
      @contact.locale = 'en-EN'
      @contact.organisation = 'Snake Oil Ltd.'
      @contact.region = 'Orange County'
      @contact.salutation = 'Dear'
      @contact.state = 'Oregon'
      @contact.title = 'Chief Officer'
      @contact.zip = '90210'
      expect(@contact.address).to eq('Example Street')
      expect(@contact.birthday).to eq('01.01.1970')
      expect(@contact.city).to eq('Example Creek')
      expect(@contact.country).to eq('US')
      expect(@contact.external_id).to eq('123')
      expect(@contact.firstname).to eq('Jane')
      expect(@contact.gender).to eq('Mrs.')
      expect(@contact.hnr).to eq('1234')
      expect(@contact.lastname).to eq('Doe')
      expect(@contact.locale).to eq('en-EN')
      expect(@contact.organisation).to eq('Snake Oil Ltd.')
      expect(@contact.region).to eq('Orange County')
      expect(@contact.salutation).to eq('Dear')
      expect(@contact.state).to eq('Oregon')
      expect(@contact.title).to eq('Chief Officer')
      expect(@contact.zip).to eq('90210')

      expect(@contact.get_body.to_json).to eq("{\"custom_fields\":{},\"standard_fields\":{\"address\":\"Example Street\",\"birthday\":\"01.01.1970\",\"city\":\"Example Creek\",\"country\":\"US\",\"external_id\":\"123\",\"firstname\":\"Jane\",\"gender\":\"Mrs.\",\"hnr\":\"1234\",\"lastname\":\"Doe\",\"locale\":\"en-EN\",\"organisation\":\"Snake Oil Ltd.\",\"region\":\"Orange County\",\"salutation\":\"Dear\",\"state\":\"Oregon\",\"title\":\"Chief Officer\",\"zip\":\"90210\"}}")
    end

  end

  context 'test' do
    before do
      @contact = MaileonRuby3::Contact.new(apikey: '006b7e49-3755-48a2-8240-84dff4b37419', email: 'mail@florianjaeckel.de', debug: false )
      #@contact.src = 'vorablesen'
      #@contact.doimailing = '1a9i59Nq'
      #@contact.doi = true
      #@contact.doiplus = true
      #@contact.sync_mode = 1

      #@contact.firstname = 'Florian'
      #@contact.lastname = 'Jäckel'
      #@contact.add_custom_fields('Username', 'skurrilo')
      #@contact.add_custom_fields('Newsletter Vorablesen', 1)
      #@contact.add_custom_fields('Newsletter Junior', 0)
      #@contact.add_custom_fields('Anzahl Externe Links', 4712)
    end

    it 'creates user' do
      @contact.add_custom_field('Username', '')
      @contact.add_custom_field('Newsletter Vorablesen', '')
      @contact.add_custom_field('Newsletter Junior', '')
      @contact.add_custom_field('Anzahl Externe Links', '')
      @contact.get
    end
  end
end