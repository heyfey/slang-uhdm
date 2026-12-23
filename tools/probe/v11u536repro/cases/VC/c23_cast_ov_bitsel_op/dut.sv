module leaf(input logic a);
endmodule
module mid #(parameter SZ = 32'h0001_0000)(input logic [31:0] x);
  leaf u(.a(x[$clog2(SZ)-1]));
endmodule
module top; localparam logic [31:0] M = 32'hFFFF0000; logic [31:0] x; mid #(.SZ(32'(~M + 1'b1))) m(.x(x)); endmodule
