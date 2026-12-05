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
typedef union packed { logic [p::W-1:0] x; logic [p::W-1:0] y; } word_t;
module dut(input word_t a, output word_t b);
  wire word_t w;
  assign w = a;
  assign b = w;
endmodule
