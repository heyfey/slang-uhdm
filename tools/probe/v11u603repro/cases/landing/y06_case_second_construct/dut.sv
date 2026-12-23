module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut #(parameter N = 2, parameter M = 1) (input logic clk, input logic [3:0] d, output logic [3:0] q);
  if (N == 0) begin : z assign q[3] = d[3]; end
  case (M)
    1: begin
      for (genvar i = 0; i < N; i++) begin : arr
        dff r(.clk(clk), .d(d[i]), .q(q[i]));
      end
    end
  endcase
endmodule
