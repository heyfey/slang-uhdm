module c #(parameter bit WB = 1'b0) (input logic i, output logic o);
  localparam int S = WB ? 2 : $clog2(4);
  logic a [S+1];
  assign a[0] = i;
  assign o = a[0];
endmodule
module top(input logic i, output logic o);
  c u(.i(i), .o(o));
endmodule
