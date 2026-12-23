module top #(parameter W = 8, parameter D = 4) (input logic clk, input logic [1:0] a, input logic [W-1:0] din, output logic [W-1:0] dout [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    bit [W-1:0] RAM [D-1:0];
    always @(posedge clk) RAM[a] <= din;
    assign dout[i] = RAM[a];
  end
endmodule
