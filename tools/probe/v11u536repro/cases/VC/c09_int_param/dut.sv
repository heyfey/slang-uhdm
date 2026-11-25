module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid #(parameter int SZ = 16)(input logic [31:0] x);
  leaf #(.W($clog2(SZ))) u(.a(x[$clog2(SZ)-1:0]));
endmodule
module top; logic [31:0] x; mid #(.SZ(64)) m(.x(x)); endmodule
