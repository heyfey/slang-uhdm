typedef logic [7:0] by_t;
module top(input logic clk, input logic [1:0] we, input logic [7:0] d, output logic [15:0] o);
  if (1) begin : g
    by_t [1:0] be;
    always_ff @(posedge clk)
      for (int i = 0; i < 2; i++) if (we[i]) be[i] <= d;
    assign o = be;
  end
endmodule
