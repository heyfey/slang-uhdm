typedef struct packed { logic [7:0] m; logic b; } e_t;
module sub(input logic clk);
  e_t arr [4];
endmodule
module top(input logic clk, output logic [3:0] o);
  sub u(.clk(clk));
  assign o = u.arr[1].m[3:0];
endmodule
