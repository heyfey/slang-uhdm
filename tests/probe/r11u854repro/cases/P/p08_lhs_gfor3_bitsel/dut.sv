module top(input logic clk, input logic [2:0] addr, input logic [7:0] data, output logic [7:0] q);
  for (genvar i = 0; i < 3; i = i + 1) begin : gen
    logic [7:0] mem [7:0];
  end
  always_ff @(posedge clk)
    gen[2].mem[addr] <= data;
endmodule
