module M(input logic a);
endmodule

module top(input logic [1:0] a);
  M m [1:0] (.a);
endmodule
