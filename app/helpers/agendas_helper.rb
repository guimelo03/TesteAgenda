module AgendasHelper
  def agenda_meeting_link(agenda)
    url = agenda.meeting_link_url
    return nil if url.blank?

    uri = URI.parse(url)
    nil unless uri.is_a?(URI::HTTP) || uri.is_a?(URI::HTTPS)

    uri.to_s
  rescue URI::InvalidURIError
      nil
  end
end
