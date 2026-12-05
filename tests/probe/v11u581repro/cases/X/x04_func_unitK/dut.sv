package p;
  parameter int W = 8;
  localparam int L = 6;
  parameter int A [2] = '{4, 5};
  typedef struct packed { logic [3:0] w; } s_t;
  parameter s_t S = '{w: 4'd9};
  typedef logic [W-1:0] n_t;
  typedef n_t al_t;
  function automatic int f(int x); return x + 1; endfunction
endpackage
parameter int K = 2;
typedef logic [p::W-1:0] word_t;
module dut(input logic [7:0] a, output logic [7:0] b);
  function automatic word_t g(input logic [K-1:0] x, input word_t y); return y; endfunction
  assign b = g(2'b0, a);
endmodule
