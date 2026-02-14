class WaterQualityChecker
    def initialize(species_profile)
      @species_profile = species_profile
    end
  
    def check(reading)
      alerts = []
      thresholds = @species_profile.thresholds
  
      check_temperature(reading.temperature, thresholds[:temperature], alerts)
      check_ph(reading.ph, thresholds[:ph], alerts)
      check_dissolved_oxygen(reading.dissolved_oxygen, thresholds[:dissolved_oxygen], alerts)
  
      alerts
    end
  
    private
  
    def check_temperature(value, limits, alerts)
      return unless limits
  
      if value < limits[:min]
        alerts << "Temperature too low: #{value}°C (min: #{limits[:min]}°C)"
      elsif value > limits[:max]
        alerts << "Temperature too high: #{value}°C (max: #{limits[:max]}°C)"
      end
    end
  
    def check_ph(value, limits, alerts)
      return unless limits
  
      if value < limits[:min]
        alerts << "pH too low: #{value} (min: #{limits[:min]})"
      elsif value > limits[:max]
        alerts << "pH too high: #{value} (max: #{limits[:max]})"
      end
    end
  
    def check_dissolved_oxygen(value, limits, alerts)
      return unless limits
  
      if value < limits[:min]
        alerts << "Dissolved oxygen too low: #{value} mg/L (min: #{limits[:min]} mg/L)"
      end
    end
end