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
parameter int K = p::W;
module dut(input logic [K-1:0] a, output logic [K-1:0] b);
  wire [K-1:0] w;
  assign w = a;
  assign b = w;
endmodule
