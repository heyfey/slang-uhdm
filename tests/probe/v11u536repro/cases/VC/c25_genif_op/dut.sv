module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid #(parameter SZ = 32'h100)(input logic [31:0] x);
  if (SZ > 4) begin : g
    leaf #(.W($clog2(SZ))) u(.a(x[$clog2(SZ)-1:0]));
  end
endmodule
module top; logic [31:0] x; mid #(.SZ(32'h1000)) m(.x(x)); endmodule
