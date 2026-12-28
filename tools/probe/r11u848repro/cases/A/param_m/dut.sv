// task 848 grid A: kind param, escaped name \-x
module top(input logic i, output logic o);
  localparam int \-x = 3;
  assign o = i & (\-x == 3);
endmodule
