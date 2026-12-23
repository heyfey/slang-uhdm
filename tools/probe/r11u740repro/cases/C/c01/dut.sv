package p;
  parameter logic [15:0] X = {8'(4'hA), 8'(4'hB)};
endpackage
module dut import p::*; (output logic [15:0] o);
  assign o = X;
endmodule
