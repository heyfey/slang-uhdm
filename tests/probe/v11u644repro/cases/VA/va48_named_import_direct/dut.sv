package p;
  typedef logic [3:0] t_t;
endpackage
package q;
  import p::t_t;
  export p::t_t;
endpackage
module top (input logic s, output logic [3:0] o);
  import p::t_t;
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign o = f(s);
endmodule
