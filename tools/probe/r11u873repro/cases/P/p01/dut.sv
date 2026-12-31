typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a);
  output logic [3:0] a;
  assign a = 4'h3;
endmodule
module top;
  logic [3:0] a;
  sub u(.a(a));
endmodule
