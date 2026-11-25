module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid #(parameter SZ = 32'h10)(input logic [31:0] x);
  leaf #(.W($clog2(SZ))) u(.a(x[$clog2(SZ)-1:0]));
endmodule
module top; logic [31:0] x;
  mid #(.SZ(32'h100)) m1(.x(x));
  mid #(.SZ(64)) m2(.x(x));
  mid m3(.x(x));
endmodule
