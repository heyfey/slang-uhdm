package cp;
  typedef struct packed { int unsigned A; int unsigned B; } c_t;
  function automatic c_t mk(int unsigned a, int unsigned b);
    mk = '{A: a, B: b};
  endfunction
endpackage
module dut (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  localparam cp::c_t C = cp::mk(8, 8);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef struct packed { logic [C.A-1:0] a; logic [C.B-1:0] w; } r_t;
  t_t x;
  r_t r;
  assign x = '{m: a, s: 1'b1};
  assign r = '{a: x.m, w: d};
  assign o = r;
endmodule
