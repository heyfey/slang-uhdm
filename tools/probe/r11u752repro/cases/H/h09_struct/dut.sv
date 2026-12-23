module child(input logic clk);
  typedef struct { logic [15:0] f [0:3]; } s_t;
  s_t s;
  always_ff @(posedge clk) s.f[0] <= s.f[0] + 16'd1;
endmodule
module top(input logic clk, output logic [7:0] o);
  child u(.clk(clk));
  assign o = u.s.f[3][7:0];
endmodule
