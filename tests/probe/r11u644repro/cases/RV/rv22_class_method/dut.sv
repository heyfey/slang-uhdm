package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  class C;
    function t_t f(input logic a);
      f = {4{a}};
    endfunction
  endclass
  assign o = {4{s}};
endmodule
