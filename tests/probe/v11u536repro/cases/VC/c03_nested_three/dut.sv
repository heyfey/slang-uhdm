module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid2 #(parameter DEPTH = 64)(input logic [31:0] x);
  leaf #(.W($clog2(DEPTH))) u(.a(x[$clog2(DEPTH)-1:0]));
endmodule
module mid1 #(parameter SZ = 128)(input logic [31:0] x);
  mid2 #(.DEPTH(SZ*2)) m2(.x(x));
endmodule
module top; logic [31:0] x; mid1 #(.SZ(256)) m1(.x(x)); endmodule
