package p;
  typedef enum logic [1:0] {EA, EB, EC} e_t;
  parameter e_t W = EB;
endpackage
module dut(output logic [1:0] o);
  import p::*;
  assign o = W;
endmodule
