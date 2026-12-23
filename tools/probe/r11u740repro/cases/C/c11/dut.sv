package p;
  parameter logic [71:0] X = {64'(4'hA), 8'h1};
endpackage
module dut import p::*; (output logic [71:0] o);
  assign o = X;
endmodule
