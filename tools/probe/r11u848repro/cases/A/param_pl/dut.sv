// task 848 grid A: kind param, escaped name \abc
module top(input logic i, output logic o);
  localparam int \abc = 3;
  assign o = i & (\abc == 3);
endmodule
