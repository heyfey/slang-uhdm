package p;
  parameter logic [127:0] X = {64'(32'h1), 64'(32'h2)};
endpackage
module dut import p::*; (output logic [127:0] o);
  assign o = X;
endmodule
