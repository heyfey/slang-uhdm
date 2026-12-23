module c(input logic rst, logic [1:0] d);
endmodule
module top;
  logic r; logic [1:0] q;
  c u(r, q);
endmodule
