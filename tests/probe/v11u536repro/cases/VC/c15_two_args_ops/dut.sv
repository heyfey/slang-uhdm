module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid #(parameter A = 16, parameter B = 4)(input logic [31:0] x);
  leaf #(.W($clog2(A)-$clog2(B))) u(.a(x[$clog2(A)-1:$clog2(B)]));
endmodule
module top; logic [31:0] x; mid #(.A(256), .B(8)) m(.x(x)); endmodule
