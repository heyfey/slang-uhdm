typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a);
  input a;
  wire s_t [1:0] a;
endmodule
module top;
  wire s_t [1:0] a;
  sub u(.a(a));
endmodule
