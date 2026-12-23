localparam W = 8;
localparam U = (W)'('b??1?_????);
module sub (input logic [7:0] a, output logic y);
  assign y = a == U;
endmodule
module top (input logic [7:0] a, output logic [1:0] y);
  assign y[0] = a == U;
  sub s (.a(a), .y(y[1]));
endmodule
