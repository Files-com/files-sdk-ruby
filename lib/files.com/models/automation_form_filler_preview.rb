# frozen_string_literal: true

module Files
  # Files::AutomationFormFillerPreview is the Ruby SDK's representation of Files.com API AutomationFormFillerPreview objects.
  # Each instance keeps its API field values in +attributes+.
  class AutomationFormFillerPreview
    # @return [Hash] request configuration retained for later operations on this record.
    attr_reader :options
    # @return [Hash] API field values keyed by Symbol.
    attr_reader :attributes

    # Builds a local record without sending an API request.
    # @param attributes [Hash] API field values keyed by Symbol.
    # @param options [Hash] request configuration; see {Files::Api.send_request}.
    def initialize(attributes = {}, options = {})
      @attributes = attributes || {}
      @options = options || {}
    end

    # Form Filler inspection or preview ID.
    # @return [Integer, nil] the field value, or nil when absent.
    def id
      @attributes[:id]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [Integer, nil] the new field value.
    # @return [Integer, nil] the assigned value.
    def id=(value)
      @attributes[:id] = value
    end

    # Workspace ID. `0` means the default workspace.
    # @return [Integer, nil] the field value, or nil when absent.
    def workspace_id
      @attributes[:workspace_id]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [Integer, nil] the new field value.
    # @return [Integer, nil] the assigned value.
    def workspace_id=(value)
      @attributes[:workspace_id] = value
    end

    # Operation: inspect or preview.
    # @return [String, nil] the field value, or nil when absent.
    def mode
      @attributes[:mode]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [String, nil] the new field value.
    # @return [String, nil] the assigned value.
    def mode=(value)
      @attributes[:mode] = value
    end

    # Status: pending, processing, completed, or failed.
    # @return [String, nil] the field value, or nil when absent.
    def status
      @attributes[:status]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [String, nil] the new field value.
    # @return [String, nil] the assigned value.
    def status=(value)
      @attributes[:status] = value
    end

    # Template format: docx, xlsx, or pdf.
    # @return [String, nil] the field value, or nil when absent.
    def format
      @attributes[:format]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [String, nil] the new field value.
    # @return [String, nil] the assigned value.
    def format=(value)
      @attributes[:format] = value
    end

    # Placeholders and block tags with their document locations, or named PDF fields with their types, options, and maximum text lengths.
    # @return [Array<Hash>, nil] the field value, or nil when absent.
    def fields
      @attributes[:fields]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [Array<Hash>, nil] the new field value.
    # @return [Array<Hash>, nil] the assigned value.
    def fields=(value)
      @attributes[:fields] = value
    end

    # Failure type and message.
    # @return [Hash, nil] the field value, or nil when absent.
    def error
      @attributes[:error]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [Hash, nil] the new field value.
    # @return [Hash, nil] the assigned value.
    def error=(value)
      @attributes[:error] = value
    end

    # Signed PDF preview URL valid for ten minutes.
    # @return [String, nil] the field value, or nil when absent.
    def preview_url
      @attributes[:preview_url]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [String, nil] the new field value.
    # @return [String, nil] the assigned value.
    def preview_url=(value)
      @attributes[:preview_url] = value
    end

    # Creation time. Records and generated files expire after 24 hours.
    # @return [String, nil] the field value, or nil when absent.
    def created_at
      @attributes[:created_at]
    end

    # DOCX, XLSX, or PDF template file path.
    # @return [String, nil] the field value, or nil when absent.
    def template_file
      @attributes[:template_file]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [String, nil] the new field value.
    # @return [String, nil] the assigned value.
    def template_file=(value)
      @attributes[:template_file] = value
    end

    # TransformScript mapping script. Required for PDF templates.
    # @return [String, nil] the field value, or nil when absent.
    def mapping_script
      @attributes[:mapping_script]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [String, nil] the new field value.
    # @return [String, nil] the assigned value.
    def mapping_script=(value)
      @attributes[:mapping_script] = value
    end

    # Flatten filled PDF fields.
    # @return [Boolean, nil] the field value, or nil when absent.
    def flatten_pdf
      @attributes[:flatten_pdf]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [Boolean, nil] the new field value.
    # @return [Boolean, nil] the assigned value.
    def flatten_pdf=(value)
      @attributes[:flatten_pdf] = value
    end

    # Automatically size PDF text fields to fit their values.
    # @return [Boolean, nil] the field value, or nil when absent.
    def shrink_pdf_text
      @attributes[:shrink_pdf_text]
    end

    # Changes the local field value. Call {#save} to persist changes.
    # @param value [Boolean, nil] the new field value.
    # @return [Boolean, nil] the assigned value.
    def shrink_pdf_text=(value)
      @attributes[:shrink_pdf_text] = value
    end

    # Persists local attributes by creating or updating this record.
    # @return [true] after the request succeeds.
    # @raise [Files::Error] if the API request fails.
    # @raise [Files::NotImplementedError] if this record already has an id; updates are unsupported.
    def save
      if @attributes[:id]
        raise NotImplementedError.new("The AutomationFormFillerPreview object doesn't support updates.")
      else
        new_obj = AutomationFormFillerPreview.create(@attributes, @options)
        @attributes = new_obj.attributes
        @options = @options.merge(new_obj.options)
      end

      true
    end

    # Show Automation Form Filler Preview
    #
    # @param id [Integer] Automation Form Filler Preview ID.
    # @param params [Hash] API parameters, keyed by Symbol.
    # @param options [Hash] Request configuration; see {Files::Api.send_request}.
    # @return [Files::AutomationFormFillerPreview] the returned record.
    # @raise [Files::MissingParameterError] if a required parameter is missing.
    # @raise [Files::InvalidParameterError] if a parameter has an invalid Ruby type.
    # @raise [Files::Error] if the API request fails.
    def self.find(id, params = {}, options = {})
      params = (params || {}).dup
      params[:id] = id
      raise InvalidParameterError.new("Bad parameter: id must be an Integer") if !params[:id].nil? and !params[:id].is_a?(Integer)
      raise MissingParameterError.new("Parameter missing: id") if params[:id].nil?

      response, options = Api.send_request("/automation_form_filler_previews/#{params[:id]}", :get, params, options) { |reply| reply.require_object("AutomationFormFillerPreview") }
      AutomationFormFillerPreview.new(response.data, options)
    end

    # (see .find)
    def self.get(id, params = {}, options = {})
      find(id, params, options)
    end

    # Create Automation Form Filler Preview
    #
    # @param params [Hash] API parameters, keyed by Symbol.
    # @option params [String] mode Required. Operation: inspect or preview.
    # @option params [String] template_file Required. DOCX, XLSX, or PDF template file path.
    # @option params [String] mapping_script TransformScript mapping script. Required for PDF templates.
    # @option params [Boolean] flatten_pdf Flatten filled PDF fields.
    # @option params [Boolean] shrink_pdf_text Automatically size PDF text fields to fit their values.
    # @param options [Hash] Request configuration; see {Files::Api.send_request}.
    # @return [Files::AutomationFormFillerPreview] the returned record.
    # @raise [Files::MissingParameterError] if a required parameter is missing.
    # @raise [Files::InvalidParameterError] if a parameter has an invalid Ruby type.
    # @raise [Files::Error] if the API request fails.
    def self.create(params = {}, options = {})
      raise InvalidParameterError.new("Bad parameter: mode must be an String") if !params[:mode].nil? and !params[:mode].is_a?(String)
      raise InvalidParameterError.new("Bad parameter: template_file must be an String") if !params[:template_file].nil? and !params[:template_file].is_a?(String)
      raise InvalidParameterError.new("Bad parameter: mapping_script must be an String") if !params[:mapping_script].nil? and !params[:mapping_script].is_a?(String)
      raise InvalidParameterError.new("Bad parameter: flatten_pdf must be a single value, not #{params[:flatten_pdf].class}") if [ Array, Hash ].any? { |klass| params[:flatten_pdf].is_a?(klass) }
      raise InvalidParameterError.new("Bad parameter: shrink_pdf_text must be a single value, not #{params[:shrink_pdf_text].class}") if [ Array, Hash ].any? { |klass| params[:shrink_pdf_text].is_a?(klass) }
      raise MissingParameterError.new("Parameter missing: mode") if params[:mode].nil?
      raise MissingParameterError.new("Parameter missing: template_file") if params[:template_file].nil?

      response, options = Api.send_request("/automation_form_filler_previews", :post, params, options) { |reply| reply.require_object("AutomationFormFillerPreview") }
      AutomationFormFillerPreview.new(response.data, options)
    end
  end
end
