module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  if (1) begin : g
    assign o = $bits(8'h1) + 1;
  end
endmodule
