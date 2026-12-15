require 'spec_helper'
require 'excon'
require 'support/mock_maileon'

INVALID_API_KEY = 'abcdefghijklmnop'.freeze

describe MaileonRuby3::API do

  describe '.initialize' do
    context 'without API key' do
      it { expect { MaileonRuby3::API.new }.to raise_error(ArgumentError, 'You must provide Maileon API key')}
    end
    context 'with API key' do
      it { expect(MaileonRuby3::API.new(MockMaileonRuby3::API_KEY)).to be_an_instance_of MaileonRuby3::API }
    end
    context 'with environment-based API key' do
      it {
        ENV['MAILEON_APIKEY'] = MockMaileonRuby3::API_KEY
        is_expected.to be_an_instance_of MaileonRuby3::API
      }
    end
  end

  describe MaileonRuby3::API.new(MockMaileonRuby3::API_KEY) do
    context 'when initiliased' do
      it { is_expected.to have_attributes(:host => a_string_starting_with("https://")) }
      it { is_expected.to have_attributes(:path => a_string_starting_with("/")) }
      it { is_expected.to have_attributes(:apikey => Base64.encode64(MockMaileonRuby3::API_KEY).strip) }
      it { is_expected.to have_attributes(:debug => false) }
      it { is_expected.to have_attributes(:session => be) }
    end
  end

  describe MaileonRuby3::API.new(MockMaileonRuby3::API_KEY, true) do
    context 'with debug flag' do
      it { is_expected.to have_attributes(:debug => true) }
    end
  end

  describe '.ping' do
    context 'with invalid API key' do
      it {
        @maileon = MaileonRuby3::API.new(INVALID_API_KEY)
        r = @maileon.ping
        printf(@maileon.to_json)

        printf(r.to_json)

        exit

        expect(@maileon.ping.status).to eq 401
      }
    end
    context 'with valid API key' do
      it {
        @maileon = MaileonRuby3::API.new(MockMaileonRuby3::API_KEY)
        t = @maileon.ping
        print t.to_json

        expect(@maileon.ping.status).to eq 200
      }
    end
  end

  describe '.create_contact' do
    before(:all) do
      @maileon = MaileonRuby3::API.new(MockMaileonRuby3::API_KEY)
    end
    context 'without parameters' do
      it { expect { @maileon.create_contact() }.to raise_error(ArgumentError) }
    end
    context 'with empty parameters' do
      it { expect { @maileon.create_contact({}) }.to raise_error(ArgumentError, "No parameters.") }
    end
    context 'without email' do
      it { expect { @maileon.create_contact({:permission => 1}) }.to raise_error(ArgumentError, "Email is mandatory.") }
    end
    context 'with invalid email' do
      it { expect { @maileon.create_contact({ :email => 'dummy@email' }) }.to raise_error(MaileonRuby3::Errors::ValidationError, "Invalid email format.") }
      it { expect { @maileon.create_contact({ :email => 'dummy@email.2' }) }.to raise_error(MaileonRuby3::Errors::ValidationError, "Invalid email format.") }
      it { expect { @maileon.create_contact({ :email => 'dummy@.2' }) }.to raise_error(MaileonRuby3::Errors::ValidationError, "Invalid email format.") }
      it { expect { @maileon.create_contact({ :email => '@dummy.de' }) }.to raise_error(MaileonRuby3::Errors::ValidationError, "Invalid email format.") }
    end
    context 'with valid email' do
     it { expect { @maileon.create_contact({ :email => 'dummy@email.com' }) }.not_to raise_error }
     it { expect { @maileon.create_contact({ :email => 'dummy@some.email.de' }) }.not_to raise_error }
     it { expect { @maileon.create_contact({ :email => 'dummy.some+filter@email.some-tld.de' }) }.not_to raise_error }
     it { expect(@maileon.create_contact({ :email => 'dummy@tld.de' }).status).to eq 200 }
    end
    context 'with invalid API key' do
     it {
       @maileon = MaileonRuby3::API.new(INVALID_API_KEY)
       expect(@maileon.create_contact({ :email => 'dummy@tld.de' }).status).to eq 401
     }
    end
  end

  describe '.delete_contact' do
    before(:all) do
      @maileon = MaileonRuby3::API.new(MockMaileonRuby3::API_KEY)
    end
    context 'without parameters' do
      it { expect { @maileon.delete_contact() }.to raise_error(ArgumentError) }
    end
    context 'with empty parameters' do
      it { expect { @maileon.delete_contact({}) }.to raise_error(ArgumentError, "No parameters.") }
    end
    context 'without email' do
      it { expect { @maileon.delete_contact({:permission => 1}) }.to raise_error(ArgumentError, "Email is mandatory.") }
    end
    context 'with invalid email' do
      it { expect { @maileon.delete_contact({ :email => 'dummy@email' }) }.to raise_error(MaileonRuby3::Errors::ValidationError, "Invalid email format.") }
      it { expect { @maileon.delete_contact({ :email => 'dummy@email.2' }) }.to raise_error(MaileonRuby3::Errors::ValidationError, "Invalid email format.") }
      it { expect { @maileon.delete_contact({ :email => 'dummy@.2' }) }.to raise_error(MaileonRuby3::Errors::ValidationError, "Invalid email format.") }
      it { expect { @maileon.delete_contact({ :email => '@dummy.de' }) }.to raise_error(MaileonRuby3::Errors::ValidationError, "Invalid email format.") }
    end
    context 'with valid email' do
     it { expect { @maileon.delete_contact({ :email => 'dummy@email.com' }) }.not_to raise_error }
     it { expect { @maileon.delete_contact({ :email => 'dummy@some.email.de' }) }.not_to raise_error }
     it { expect { @maileon.delete_contact({ :email => 'dummy.some+filter@email.some-tld.de' }) }.not_to raise_error }
     it { expect(@maileon.delete_contact({ :email => 'dummy@tld.de' }).status).to eq 200 }
    end
    context 'with invalid API key' do
     it {
       @maileon = MaileonRuby3::API.new(INVALID_API_KEY)
       expect(@maileon.delete_contact({ :email => 'dummy@tld.de' }).status).to eq 401
     }
    end
  end

end