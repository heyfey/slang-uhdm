package p;
  typedef logic [7:0] w_t;
  parameter w_t W = w_t'(3 + 1);
endpackage
module dut(output logic [7:0] o);
  import p::*;
  assign o = W;
endmodule
