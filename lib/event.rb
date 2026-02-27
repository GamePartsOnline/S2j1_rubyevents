require 'time'

class Event
  attr_accessor :start_date, :duration, :title, :attendees

  def initialize(start_date, duration, title, attendees = [])
    @start_date = Time.parse(start_date)
    @duration   = duration
    @title      = title
    @attendees  = attendees
  end

  def postpone_24h
    @start_date = @start_date + 86400
  end
  
  def end_date
    @start_date + (@duration * 60)
  end
  
  def is_past?
    @start_date < Time.now
  end
  
  def is_future?
    !is_past?
  end
  
  def is_soon?
    is_future? && (@start_date - Time.now) <= 1800
  end

  def to_s
    puts "Titre   : #{@title}"
    puts "Début   : #{@start_date.strftime("%H:%M %d/%m/%Y")}"
    puts "Durée   : #{@duration} minutes"
    puts "Invités : #{@attendees.join(", ")}"
  end

end