package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x);
    f = '{a: x, b: 4};
  endfunction
endpackage
module dut #(parameter int N = 3)(output logic [31:0] o);
  import p::*;
  localparam cfg_t C = f(N);
  assign o = 0;
endmodule
