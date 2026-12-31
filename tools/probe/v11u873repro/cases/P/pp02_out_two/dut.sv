typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a, b);
  output s_t [1:0] a, b;
endmodule
module top;
  wire s_t [1:0] a, b;
  sub u(.a(a), .b(b));
endmodule
