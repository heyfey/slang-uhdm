module c(input logic clk, input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    always_ff @(posedge clk) begin
      automatic logic t;
      t = a[i];
      x[i] <= t;
    end
  end
endmodule
module dut(input logic clk, input logic [1:0] a, output logic [1:0] x);
  c u(clk, a, x);
endmodule
