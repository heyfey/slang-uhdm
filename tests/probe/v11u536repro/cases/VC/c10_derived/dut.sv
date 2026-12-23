module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid #(parameter SZ = 16, parameter SZ2 = SZ * 2)(input logic [31:0] x);
  leaf #(.W($clog2(SZ2))) u(.a(x[$clog2(SZ2)-1:0]));
endmodule
module top; logic [31:0] x; mid #(.SZ(8)) m(.x(x)); endmodule
