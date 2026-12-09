package p;
  typedef logic [3:0] t_t;
endpackage
module top (input logic s, output logic [3:0] o);
  typedef p::t_t m_t;
  function automatic m_t f(input logic a);
    f = {4{a}};
  endfunction
  assign o = f(s);
endmodule
