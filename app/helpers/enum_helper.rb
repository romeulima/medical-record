module EnumHelper
  def enum_t(record, attribute)
    return nil unless record.send(attribute).present?
    
    model_name = record.class.name.underscore
    value = record.send(attribute)
    
    I18n.t("enums.#{model_name}.#{attribute}.#{value}")
  end
  
  def enum_options_for_select(klass, attribute)
    model_name = klass.name.underscore
    klass.send(attribute.to_s.pluralize).keys.map do |key|
      [I18n.t("enums.#{model_name}.#{attribute}.#{key}"), key]
    end
  end
end
