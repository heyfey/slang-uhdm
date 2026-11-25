module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid #(parameter SZ = 32'h0000_0100)(input logic [31:0] x);
  localparam LP = SZ;
  leaf #(.W($clog2(LP)-1)) u(.a(x[$clog2(LP)-1:1]));
endmodule
module top; logic [31:0] x; mid m(.x(x)); endmodule
