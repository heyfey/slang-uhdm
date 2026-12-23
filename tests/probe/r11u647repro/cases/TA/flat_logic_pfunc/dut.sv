package p;
  typedef logic [1:0] v_t;
  typedef logic [1:0][1:0] u_t;
  function automatic logic pf(input u_t a);
    return a[0];
  endfunction
endpackage

module top (input logic [3:0] i, output logic o);
  assign o = p::pf(i);
endmodule
