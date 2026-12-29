module top(input logic clk, input logic [2:0] addr, input logic [7:0] data, output logic [7:0] q);
  for (genvar i = 0; i < 1; i = i + 1) begin : gen
    logic [7:0] cnt;
  end
  always_ff @(posedge clk)
    gen[0].cnt <= gen[0].cnt + 8'd1;
endmodule
