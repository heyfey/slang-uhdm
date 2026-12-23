package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{x, y};
  endfunction
endpackage
module dut(output logic [31:0] o);
  import p::*;
  localparam cfg_t C = f(1, 2);
  assign o = 0;
endmodule
