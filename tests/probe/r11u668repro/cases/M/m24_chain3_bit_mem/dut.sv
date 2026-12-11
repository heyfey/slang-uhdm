module leaf #(parameter P = 0, parameter W = 8, parameter D = 4) (input logic clk, input logic [1:0] a, input logic [W-1:0] din, output logic [W-1:0] dout);
  if (P == 1) begin : g0
    assign dout = din;
  end else begin : g1
    bit [W-1:0] RAM [D-1:0];
    always @(posedge clk) RAM[a] <= din;
    assign dout = RAM[a];
  end
endmodule
module mid (input logic clk, input logic [1:0] a, input logic [7:0] din, output logic [7:0] dout);
  leaf l (.clk(clk), .a(a), .din(din), .dout(dout));
endmodule
module top (input logic clk, input logic [1:0] a, input logic [7:0] din, output logic [7:0] dout);
  mid m (.clk(clk), .a(a), .din(din), .dout(dout));
endmodule
