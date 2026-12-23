package q;
  typedef logic [1:0] ut_e;
  typedef ut_e [0:2] row_t;
endpackage
module ch import q::*; #(parameter row_t UT = '0) (output logic [5:0] o);
  assign o = UT;
endmodule
module dut (output logic [5:0] o);
  ch u (.o(o));
endmodule
