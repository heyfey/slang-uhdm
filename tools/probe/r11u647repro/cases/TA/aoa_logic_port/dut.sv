package p;
  typedef logic [1:0] v_t;
  typedef v_t u_t;
endpackage

module top (input p::u_t i, output logic o);
  assign o = i[0];
endmodule
