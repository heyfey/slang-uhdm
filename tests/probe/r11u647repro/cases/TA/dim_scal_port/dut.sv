package p;
  typedef logic v_t;
  typedef v_t [1:0] u_t;
endpackage

module top (input p::u_t i, output logic o);
  assign o = i[0];
endmodule
