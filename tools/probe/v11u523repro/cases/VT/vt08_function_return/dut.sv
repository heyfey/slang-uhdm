package p;
  typedef struct packed { logic [1:0] a; logic t; logic [1:0] b; } st_t;
  localparam st_t D = '{a: 2'b10, t: 1'b1, b: 2'b01};
  parameter st_t E = '{b: 2'b11, a: 2'b00, t: 1'b0};
  localparam logic [1:0] Q = 2'b01;
  localparam st_t F = '{a: Q, t: 1'b1, b: 2'b10};
  localparam st_t G = '{default: 1'b1};
  localparam st_t H = '{a: 1, t: 0, b: 3};
endpackage
module top(output logic [9:0] o);
  typedef p::st_t arr_t [2];
  function automatic arr_t mk();
    arr_t r;
    r = '{default: p::D};
    return r;
  endfunction
  arr_t v;
  always_comb v = mk();
  assign o = {v[1], v[0]};
endmodule
