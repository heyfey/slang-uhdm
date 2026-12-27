module top(input logic clk, output logic [63:0] o);
  logic [1:0][31:0] a;
  for (genvar i = 0; i < 2; i++) begin
    always_ff @(posedge clk) a[i] <= $bits(a[i])'(i);
  end
  assign o = a;
endmodule
