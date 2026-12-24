package p;
  typedef struct packed { logic [1:0] a; logic t; } st_t;
  localparam st_t D = '{a: 2'b10, t: 1'b1};
endpackage
import p::*;
module top(input logic clk, output logic [5:0] o);
  st_t v [2];
  always_ff @(posedge clk) v <= '{default: D};
endmodule
