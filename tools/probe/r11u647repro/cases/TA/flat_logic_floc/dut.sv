package p;
  typedef logic [1:0] v_t;
  typedef logic [1:0][1:0] u_t;
endpackage

module top (input logic [3:0] i, output logic o);
  function automatic logic f(input logic a);
    p::u_t l;
    l[0] = a;
    return l[0];
  endfunction
  assign o = f(i[0]);
endmodule
