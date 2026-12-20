module c #(parameter bit WB = 1'b0) (input logic i, output logic o);
  localparam int S = WB ? 3 - 1 : 2;
  logic a [S+1];
  assign a[0] = i;
  assign o = a[0];
endmodule
module top(input logic i, output logic o1, o2);
  c u1(.i(i), .o(o1));
  c #(.WB(1'b1)) u2(.i(i), .o(o2));
endmodule
