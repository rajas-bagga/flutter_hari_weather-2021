class WindDirection {
  static getDirection(var degrees) {
    
    if (degrees < 22.5 && degrees > 0 || degrees < 360 && degrees > 337.5)
      return "North";
    
    else if (degrees > 157.5 && degrees < 202.5)
      return "South";
    
    else if (degrees > 22.5 && degrees < 67.5)
      return "North East";
      
    else if (degrees < 337.5 && degrees > 292.5)
      return "North West";
    
    else if (degrees > 112.5 && degrees < 157.5)
      return "South East";
    
    else if (degrees > 202.5 && degrees < 247.5)
      return "South West";
    
    else if (degrees > 67.5 && degrees < 112.5)
      return "East";
    
    else 
      return "West";
    
  }
}