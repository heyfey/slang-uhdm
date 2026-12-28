// task 848 grid A: kind net, escaped name \a::b
module top(input logic i, output logic o);
  wire \a::b ;
  assign \a::b = i;
  assign o = \a::b ;
endmodule
