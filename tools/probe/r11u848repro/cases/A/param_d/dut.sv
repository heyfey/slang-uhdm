// task 848 grid A: kind param, escaped name \9num
module top(input logic i, output logic o);
  localparam int \9num = 3;
  assign o = i & (\9num == 3);
endmodule
