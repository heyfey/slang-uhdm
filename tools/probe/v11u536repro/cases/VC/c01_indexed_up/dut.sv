module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid #(parameter SZ = 32'h00000100)(input logic [31:0] x);
  leaf #(.W($clog2(SZ))) u(.a(x[2 +: $clog2(SZ)]));
endmodule
module top; logic [31:0] x; mid #(.SZ(32'h1000)) m(.x(x)); endmodule
