package p;
  typedef struct packed { logic [1:0] a; logic t; logic [1:0] b; } st_t;
  localparam st_t D = '{a: 2'b10, t: 1'b1, b: 2'b01};
  parameter st_t E = '{b: 2'b11, a: 2'b00, t: 1'b0};
  localparam logic [1:0] Q = 2'b01;
  localparam st_t F = '{a: Q, t: 1'b1, b: 2'b10};
  localparam st_t G = '{default: 1'b1};
  localparam st_t H = '{a: 1, t: 0, b: 3};
endpackage
module top(input logic clk, input logic rst, input logic [4:0] d, output logic [19:0] o);
  p::st_t v [4];
  always_ff @(posedge clk)
    if (rst) v <= '{default: p::D};
    else v[d[1:0]] <= d;
  assign o = {v[3], v[2], v[1], v[0]};
endmodule
