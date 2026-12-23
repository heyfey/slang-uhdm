package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x);
    f = '{a: x, b: 4};
  endfunction
endpackage
module dut(output logic [31:0] o);
  import p::*;
  localparam cfg_t C = f(5);
  localparam cfg_t D = f(6);
  assign o = 0;
endmodule
