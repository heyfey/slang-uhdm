module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  if ($bits(2'b0) == 2) begin : g
    assign o = i;
  end
endmodule
