module top #(parameter W = 8) (input logic clk, input logic [W-1:0] d, output logic [W-1:0] q);
  if (W > 4) begin : g
    logic [W-1:0] r = '0;
    always @(posedge clk) r <= d;
    assign q = r ^ 8'h0f;
  end
endmodule
