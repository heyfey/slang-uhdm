package p;
  typedef struct packed { int a; shortint b; } cfg_t;
  function automatic cfg_t f(int x);
    f = '{a: -x, b: -16'sd2};
  endfunction
endpackage
module dut(output logic [31:0] o);
  import p::*;
  localparam cfg_t C = f(5);
  assign o = 0;
endmodule
