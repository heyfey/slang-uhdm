module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut #(parameter N = 2, parameter M = 1) (input logic clk, input logic [3:0] d, output logic [3:0] q);
  if (N == 0) begin assign q = d; end
  else begin
    for (genvar i = 0; i < 2; i++) begin : row
      for (genvar j = 0; j < 2; j++) begin : col
        dff r(.clk(clk), .d(d[2*i+j]), .q(q[2*i+j]));
      end
    end
  end
endmodule
