# JSON implementations module
module Repositories
  module Json
    # JSON implementation of CalendarRepository
    # Generates calendar data from promotions
    require 'json'
    require 'date'

    class CalendarRepositoryJson
      include Repositories::CalendarRepository
      
      def initialize
        @promotions_path = Rails.root.join('lib', 'data', 'promotions.json')
      end
      
      def get_all
        # Get calendar data with events from promotions
        # Load promotions
        file = File.read(@promotions_path)
        promotions = JSON.parse(file)
        promotions = promotions.is_a?(Array) ? promotions : []
        
        # Get current month and year
        now = Date.today
        current_month = now.month
        current_year = now.year
        
        # Get month name
        month_names = [
          'January', 'February', 'March', 'April', 'May', 'June',
          'July', 'August', 'September', 'October', 'November', 'December'
        ]
        month_name = month_names[current_month - 1]
        
        # Get first day of month and number of days
        first_day = Date.new(current_year, current_month, 1)
        first_day_weekday = first_day.wday  # 0 = Sunday, 6 = Saturday
        num_days = Date.new(current_year, current_month, -1).day
        
        # Generate calendar days
        days = []
        
        # Add empty cells for days before the first day of the month
        first_day_weekday.times do
          days << {
            'date' => '',
            'day' => '',
            'isToday' => false
          }
        end
        
        # Add days of the month
        today = Date.today
        (1..num_days).each do |day_num|
          day_date = Date.new(current_year, current_month, day_num)
          date_str = day_date.strftime('%Y-%m-%d')
          is_today = day_date == today
          
          days << {
            'date' => date_str,
            'day' => day_num.to_s,
            'isToday' => is_today
          }
        end
        
        # Add empty cells to complete the week
        remaining_cells = 7 - (days.length % 7)
        if remaining_cells < 7
          remaining_cells.times do
            days << {
              'date' => '',
              'day' => '',
              'isToday' => false
            }
          end
        end
        
        # Convert promotions to events format
        events = promotions.map do |promo|
          {
            'title' => promo['title'],
            'description' => promo['description'],
            'type' => promo['type'],
            'date' => promo['date']
          }
        end
        
        {
          'monthName' => month_name,
          'year' => current_year,
          'days' => days,
          'events' => events
        }
      end
    end
  end
end

