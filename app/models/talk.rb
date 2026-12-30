# frozen_string_literal: true

class Talk < ApplicationRecord
  scope(:latest, -> { all.sort_by(&:given_at).reverse })

  def event
    format = type.downcase == "conference" ? "%Y" : "%B %Y"
    "#{venue} #{given_at.strftime(format)}"
  end
end
