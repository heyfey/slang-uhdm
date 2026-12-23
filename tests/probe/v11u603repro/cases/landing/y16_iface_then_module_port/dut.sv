module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
interface bus(input logic clk, input logic a);
  logic v;
  assign v = a;
endinterface
module dut #(parameter N = 2, parameter M = 1) (input logic clk, input logic [3:0] d, output logic [3:0] q);
  if (N == 0) begin assign q = d; end
  else begin
    for (genvar i = 0; i < N; i++) begin : arr
      bus b(.clk(clk), .a(d[i]));
      dff r(.clk(clk), .d(b.v), .q(q[i]));
    end
  end
endmodule
