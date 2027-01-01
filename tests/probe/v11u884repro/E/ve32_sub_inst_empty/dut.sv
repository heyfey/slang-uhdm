module sub (input logic a);
  if (1) begin end
  if (1) begin logic f; end
endmodule
module top (input logic a);
  sub u (a);
endmodule
