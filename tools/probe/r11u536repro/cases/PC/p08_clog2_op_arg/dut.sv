module mem #(parameter W = 8)(input logic [W-1:0] a);
endmodule
module tcm #(parameter SZ = 32'h00010000)(input logic [31:0] addr);
  localparam LSZ = SZ;
  mem #(.W(14)) u(.a(addr[$clog2(SZ+0)-1:2]));
endmodule
module top;
  logic [31:0] addr;
  tcm t(.addr(addr));
endmodule
