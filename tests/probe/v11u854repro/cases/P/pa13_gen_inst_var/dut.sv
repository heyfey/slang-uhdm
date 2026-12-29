module sub;
  logic [7:0] r;
endmodule

module top(input logic clk, input logic [2:0] addr, input logic [7:0] data, output logic [7:0] q);
  for (genvar i = 0; i < 2; i = i + 1) begin : gen
    sub u ();
  end
  always_ff @(posedge clk)
    gen[1].u.r <= data;
endmodule
