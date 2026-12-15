package p;
  parameter logic [65:0] X = {65'(4'hA), 1'b1};
endpackage
module dut import p::*; (output logic [65:0] o);
  assign o = X;
endmodule
