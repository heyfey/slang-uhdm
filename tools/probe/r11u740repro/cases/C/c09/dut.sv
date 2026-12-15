package p;
  parameter logic [79:0] X = {40'(4'hA), 40'(4'hB)};
endpackage
module dut import p::*; (output logic [79:0] o);
  assign o = X;
endmodule
