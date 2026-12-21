pub fn equilateral(a: Float, b: Float, c: Float) -> Bool {
  valid(a,b,c)
  && { a == b } 
  && { b == c } 
  && { c == a } 
}

pub fn isosceles(a: Float, b: Float, c: Float) -> Bool {
  valid(a,b,c) 
  && {
    { a == b } 
    || { b == c } 
    || { c == a }
  }
}

pub fn scalene(a: Float, b: Float, c: Float) -> Bool {
    valid(a,b,c) 
    && { a != b} 
    && { b != c } 
    && { c != a}
}

fn valid(a: Float, b: Float, c: Float) -> Bool {
  a +. b >. c 
  && b +. c >. a 
  && c +. a >. b 
}