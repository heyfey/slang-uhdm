interface c #(parameter bit WB = 1'b0) (input logic i);
  localparam int S = WB ? 2 : 1;
  logic a [S+1];
  assign a[0] = i;
endinterface
module top(input logic i);
  c u(.i(i));
endmodule
