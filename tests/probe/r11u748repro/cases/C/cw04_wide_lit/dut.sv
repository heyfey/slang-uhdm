package p;
  parameter logic [87:0] X = {80'(72'h01_2345_6789_ABCD_EF01), 8'h5A};
endpackage
module dut import p::*; (output logic [87:0] o);
  assign o = X;
endmodule
