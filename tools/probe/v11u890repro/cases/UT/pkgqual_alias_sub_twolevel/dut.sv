package p;
typedef logic [3:0] base_t;
typedef base_t w_t;
endpackage
module leaf(input p::w_t x, output y);
  assign y = x[0];
endmodule
module mid(input p::w_t x, output y);
  leaf l(.x(x), .y(y));
endmodule
module top(input [3:0] a, output b);
  mid m(.x(a), .y(b));
endmodule
