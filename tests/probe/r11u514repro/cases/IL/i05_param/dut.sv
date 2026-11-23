module mod #(parameter W = 1) (input [W-1:0] x);
endmodule
module top;
  logic [1:0] p, q;
  mod #(2) a(p), b(q);
endmodule
