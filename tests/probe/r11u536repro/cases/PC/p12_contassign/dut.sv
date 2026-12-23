module tcm #(parameter SZ = 32'h00010000)(input logic [31:0] addr, output logic [13:0] o);
  assign o = addr[$clog2(SZ)-1:2];
endmodule
module top;
  logic [31:0] addr;
  logic [13:0] o;
  tcm t(.addr(addr), .o(o));
endmodule
