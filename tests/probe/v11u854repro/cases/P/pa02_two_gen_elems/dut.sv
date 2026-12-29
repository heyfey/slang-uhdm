module top(input logic clk, input logic [2:0] addr, input logic [7:0] data, output logic [7:0] q);
  for (genvar i = 0; i < 1; i = i + 1) begin : g
    for (genvar j = 0; j < 2; j = j + 1) begin : h
      logic [7:0] mem [7:0];
    end
  end
  always_ff @(posedge clk)
    g[0].h[1].mem[addr] <= data;
endmodule
