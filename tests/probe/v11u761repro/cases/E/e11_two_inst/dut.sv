module c #(parameter bit WB = 1'b0) (input logic i, output logic o);
  localparam int S = WB ? 2 : 1;
  logic a [S+1];
  assign a[0] = i;
  assign o = a[0];
endmodule
module top(input logic i, output logic o, output logic o2);
  c u(.i(i), .o(o));
  c #(.WB(1'b1)) u2(.i(i), .o(o2));
endmodule
