package p;
  typedef logic [31:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module top(input logic [63:0] r, output logic [63:0] o);
  function automatic p::sh_t f(p::sh_t a);
    p::sh_t t;
    t = a;
    return t;
  endfunction
  assign o = f(r);
endmodule
