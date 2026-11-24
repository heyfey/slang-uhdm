package p;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  parameter s_t D = '{b: 1'b1, a: 2'b01};
endpackage
module top(input logic clk, input logic rst, output logic [5:0] o);
  p::s_t v [2];
  task automatic clr(); v <= '{default: p::D}; endtask
  always_ff @(posedge clk) if (rst) clr(); else v[0] <= v[1];
  assign o = {v[1], v[0]};
endmodule
