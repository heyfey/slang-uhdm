module sub #(parameter P = 0, parameter W = 8, parameter D = 4) (input logic clk, input logic [1:0] a, input logic [W-1:0] din, output logic [W-1:0] dout);
  if (P == 1) begin : g0
    assign dout = din;
  end else begin : g1
    bit [W-1:0] RAM [D-1:0];
    always @(posedge clk) RAM[a] <= din;
    assign dout = RAM[a];
  end
endmodule
module top (input logic clk, input logic [1:0] a, input logic [7:0] din, output logic [15:0] dout);
  sub u [1:0] (.clk(clk), .a(a), .din(din), .dout(dout));
endmodule
