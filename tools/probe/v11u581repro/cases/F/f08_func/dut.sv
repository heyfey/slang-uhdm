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
function automatic logic [p::W-1:0] uf(input logic [p::W-1:0] x); return x; endfunction
module dut(input logic [7:0] a, output logic [7:0] b);
  assign b = uf(a);
endmodule
