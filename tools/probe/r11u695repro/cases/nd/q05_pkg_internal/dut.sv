package p;
  typedef logic [31:0] ele_t;
  typedef ele_t [1:0] sh_t;
  sh_t pv;
  function automatic sh_t f(sh_t a);
    sh_t t;
    t = a;
    return t;
  endfunction
endpackage
module top(input logic [63:0] r, output logic [63:0] o);
  assign o = p::f(r);
endmodule
