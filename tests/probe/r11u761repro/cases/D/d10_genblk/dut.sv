module c #(parameter bit WB = 1'b0) (input logic i, output logic o);
  if (1) begin : g
  localparam int S = WB ? 2 : 1;
  logic a [S+1];
  assign a[0] = i;
  assign o = a[0];
  end
endmodule
module top(input logic i, output logic o);
  c u(.i(i), .o(o));
endmodule
