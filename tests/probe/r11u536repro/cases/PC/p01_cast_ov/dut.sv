module mem #(parameter W = 8)(input logic [W-1:0] a);
endmodule
module tcm #(parameter SZ = 32'h00010000)(input logic [31:0] addr);
  mem #(.W($clog2(SZ)-2)) u(.a(addr[$clog2(SZ)-1:2]));
endmodule
module top;
  localparam logic [31:0] MASK = 32'hFFFF0000;
  logic [31:0] addr;
  tcm #(.SZ(32'(~MASK + 1'b1))) t(.addr(addr));
endmodule
