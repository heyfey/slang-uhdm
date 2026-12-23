typedef struct { logic [7:0] arr [4]; logic b; } s_t;
module sub(input logic clk);
  s_t s;
endmodule
module top(input logic clk, output logic [3:0] o);
  sub u(.clk(clk));
  assign o = u.s.arr[1][3:0];
endmodule
