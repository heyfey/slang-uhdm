package q2;
  typedef logic [1:0] ut_e;
  typedef ut_e [0:2] row_t;
endpackage

module top (input q2::row_t i, output logic o);
  assign o = i[0][0];
endmodule
