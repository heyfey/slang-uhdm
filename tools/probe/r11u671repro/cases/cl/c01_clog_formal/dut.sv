package p;
  parameter int L = 64;
  parameter int R = L / 2;
  typedef logic [R-1:0][$clog2(R)-1:0] t_t;
  function automatic logic [R-1:0] f(logic [R-1:0] d, t_t s);
    return d ^ s[0];
  endfunction
endpackage
module dut import p::*; (input logic [R-1:0] a, output logic [R-1:0] o);
  assign o = f(a, '0);
endmodule
