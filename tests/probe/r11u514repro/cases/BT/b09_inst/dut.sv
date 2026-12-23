module c #(type T = logic [1:0]) (input T a);
endmodule
module top;
  logic [1:0] q;
  c u(q);
endmodule
