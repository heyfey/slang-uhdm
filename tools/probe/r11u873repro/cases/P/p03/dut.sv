typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a);
  output reg [3:0] a;
  initial a = 4'h3;
endmodule
module top;
  wire [3:0] a;
  sub u(.a(a));
endmodule
