module sub(output logic [7:0] o);
  assign o = 8'h1;
endmodule

module top(input logic clk, input logic [2:0] addr, input logic [7:0] data, output logic [7:0] q);
  for (genvar i = 0; i < 1; i = i + 1) begin : gen
    wire [7:0] w;
  end
  sub u(.o(gen[0].w));
endmodule
