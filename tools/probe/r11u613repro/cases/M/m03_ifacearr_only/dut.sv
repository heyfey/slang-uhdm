interface leaf (input logic clk, output logic [7:0] q);
  assign q = 8'd1;
endinterface
module top (input logic clk, output logic [7:0] o);
  leaf l[2] (.clk(clk), .q());
  assign o = 8'd0;
endmodule
