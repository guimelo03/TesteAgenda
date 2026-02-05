class BootstrapPaginationRenderer < WillPaginate::ActionView::LinkRenderer
  protected

  def html_container(html)
    tag(:nav,
      tag(:ul, html, class: "pagination pagination-sm mb-0 justify-content-center"),
      "aria-label": "Paginação"
    )
  end

  def page_number(page)
    classes = [ "page_item" ]
    classes << "active" if page == current_page

    tag(:li,
      link(page, page, class: "page-link", rel: rel_value(page)),
      class: classes.join(" ")
    )
  end

  def previous_or_next_page(page, text, classname)
    classes = [ "page-item", classname ]
    classes << "disabled" unless page

    tag(:li,
      link(text, page || "#", class: "page-link", aria: { disabled: page.nil? }),
      class: classes.join(" ")
    )
  end

  def gap
    tag(:li, tag(:span, "&hellip".html_safe, class: "page-link"), class: "page-item disabled")
  end
end
