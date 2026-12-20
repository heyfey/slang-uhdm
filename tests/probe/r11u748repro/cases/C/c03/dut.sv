package p;
  parameter logic [199:0] X = {96'({80'hA5_0123456789ABCDEF_FE, 16'hDCBA}), 104'({72'h98_76543210_0F1E2D3C, 32'h4B5A6978})};
endpackage
module dut import p::*; (output logic [199:0] o);
  assign o = X;
endmodule
