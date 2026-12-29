module top(input logic clk, input logic [2:0] addr, input logic [7:0] data, output logic [7:0] q);
  for (genvar i = 0; i < 1; i = i + 1) begin : gen
    wire [7:0] mem;
  end
  assign gen[0].mem[3] = data[0];
endmodule
