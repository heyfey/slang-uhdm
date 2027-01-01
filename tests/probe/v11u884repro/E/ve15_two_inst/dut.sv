module sub #(parameter P = 1) (input logic a);
  if (P == 1) begin end
  if (1) begin logic f; end
endmodule
module top (input logic a);
  sub #(1) u1 (a);
  sub #(0) u2 (a);
endmodule
