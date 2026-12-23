module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid(input logic [31:0] x);
  leaf #(.W($clog2(16))) u(.a(x[$clog2(16)-1:0]));
endmodule
module top; logic [31:0] x; mid m(.x(x)); endmodule
