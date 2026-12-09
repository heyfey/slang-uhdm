package p;
  typedef logic [3:0] t_t;
endpackage
package q;
  import p::*;
  localparam t_t Z = '0;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign o = f(s);
endmodule
