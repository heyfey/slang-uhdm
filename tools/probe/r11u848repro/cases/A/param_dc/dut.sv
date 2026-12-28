// task 848 grid A: kind param, escaped name \a::b
module top(input logic i, output logic o);
  localparam int \a::b = 3;
  assign o = i & (\a::b == 3);
endmodule
