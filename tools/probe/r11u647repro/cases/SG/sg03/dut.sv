package q2;
  typedef logic [1:0] ut_e;
  typedef logic [0:2][1:0] row_t;
endpackage

module top (input q2::row_t i, output logic o);
  assign o = i[0][0];
endmodule
