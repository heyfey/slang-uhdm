typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a);
  input logic [1:0][3:0] a;
endmodule
module top;
  logic [1:0][3:0] a;
  sub u(.a(a));
endmodule
