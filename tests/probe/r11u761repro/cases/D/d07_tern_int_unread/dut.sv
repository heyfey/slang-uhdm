module c #(parameter bit WB = 1'b0) (input logic i, output logic o);
  localparam int S = WB ? 2 : 1;
  logic a [S+1];
  assign o = i;
endmodule
module top(input logic i, output logic o);
  c u(.i(i), .o(o));
endmodule
