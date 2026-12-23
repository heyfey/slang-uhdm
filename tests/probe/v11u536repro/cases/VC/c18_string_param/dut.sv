module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid #(parameter logic [15:0] SZ = 16'b0000_0001_0000_0000)(input logic [31:0] x);
  leaf #(.W($clog2(SZ))) u(.a(x[$clog2(SZ)-1:0]));
endmodule
module top; logic [31:0] x; mid m(.x(x)); endmodule
