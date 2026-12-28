// task 848 grid A: kind param, escaped name \int
module top(input logic i, output logic o);
  localparam int \int = 3;
  assign o = i & (\int == 3);
endmodule
