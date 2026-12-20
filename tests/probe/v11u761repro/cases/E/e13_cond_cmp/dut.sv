module c #(parameter bit WB = 1'b0, parameter int W = 8) (input logic i, output logic o);
  localparam int S = (W > 4) ? 2 : 1;
  logic a [S+1];
  assign a[0] = i;
  assign o = a[0];
endmodule
module top(input logic i, output logic o);
  c u(.i(i), .o(o));
endmodule
