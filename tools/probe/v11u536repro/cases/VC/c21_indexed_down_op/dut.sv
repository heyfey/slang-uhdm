module leaf(input logic [1:0] a);
endmodule
module mid #(parameter SZ = 16)(input logic [31:0] x);
  leaf u(.a(x[$clog2(SZ)-1 -: 2]));
endmodule
module top; logic [31:0] x; mid #(.SZ(64)) m(.x(x)); endmodule
