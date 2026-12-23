package pk;
  typedef enum logic [1:0] {PKA, PKB} pe_t;
endpackage
module top(input logic clk, input logic [3:0] d, output logic o);
  import pk::*;
  typedef enum logic [1:0] {RED, GREEN} col_t;
  col_t top_c;
  assign top_c = d[0] ? GREEN : RED;
  if (1) begin : g
    enum logic [1:0] {GREEN, BLUE, PKA} st;
    assign st = d[1] ? BLUE : GREEN;
  end
  assign o = (g.st == g.BLUE) ^ (top_c == GREEN) ^ (d[2] == PKA[0]);
endmodule
