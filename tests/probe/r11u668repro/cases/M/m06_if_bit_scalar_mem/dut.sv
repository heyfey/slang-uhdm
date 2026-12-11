module top #(parameter P = 0, parameter D = 4) (input logic clk, input logic [1:0] a, input logic din, output logic dout);
  if (P == 1) begin : g0
    assign dout = din;
  end else begin : g1
    bit RAM [D-1:0];
    always @(posedge clk) RAM[a] <= din;
    assign dout = RAM[a];
  end
endmodule
