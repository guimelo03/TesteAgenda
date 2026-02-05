module AuditLogsHelper
  FIELD_LABEL = {
    "title" => "Título",
    "scheduled_at" => "Data e horário",
    "remote" => "Remota",
    "public" => "Pública",
    "cep" => "CEP",
    "address" => "Endereço",
    "number" => "Número",
    "complement" => "Complemento",
    "meeting_link" => "Link da reunião",
    "descriprion" => "Descrição"
  }.freeze

  IGNORED_FIELDS = %w[id created_at updated_at user_id].freeze

  def human_changes(audit_log)
    (audit_log.audited_changes || {})
      .except(*IGNORED_FIELDS)
      .map do |field, values|
        label = FIELD_LABEL[field] || field.humanize

        if values.is_a?(Array)
          old, new = values
          {
            field: label,
            before: format_value(old),
            after:  format_value(new)
          }
        else
          {
            field: label,
            before: "—",
            after:  format_value(values)
          }
        end
      end
  end

  def audit_title(log)
    changes = log.audited_changes || {}

    if log.action == "destroy"
      changes["title"].presence || "-"
    else
      title_change = changes["title"]
      if title_change.is_a?(Array)
        title_change[1].presence || title_change[0].presence || "-"
      else
        title_change.presence || "-"
      end
    end
  end


  def format_value(value)
    return "-" if value.blank?
    return value ? "Sim" : "Não" if value.in?([ true, false ])

    value.to_s
  end

  def audit_badge(action)
    case action
    when "create"
      content_tag(:span, "Criado", class: "badge bg-success")
    when "update"
      content_tag(:span, "Alterado", class: "badge bg-warning text-dark")
    when "destroy"
      content_tag(:span, "Excluído", class: "badge bg-danger")
    end
  end
end
