module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid #(parameter SZ = 16)(input logic [31:0] x);
  leaf #(.W(7)) u(.a(x[($clog2(SZ)-1)*2:0]));
endmodule
module top; logic [31:0] x; mid m(.x(x)); endmodule
