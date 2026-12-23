module top #(parameter P = 0, parameter D = 4) (input logic clk, input logic [1:0] a, input logic [7:0] din, output logic [7:0] dout);
  if (P == 1) begin : g0
    assign dout = din;
  end else begin : g1
    logic signed [7:0] RAM [D-1:0];
    always @(posedge clk) RAM[a] <= din;
    assign dout = RAM[a];
  end
endmodule
