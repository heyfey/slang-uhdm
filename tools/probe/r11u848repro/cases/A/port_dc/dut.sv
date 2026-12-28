// task 848 grid A: kind port, escaped name \a::b
module top(input logic \a::b , output logic o);
  assign o = \a::b ;
endmodule
