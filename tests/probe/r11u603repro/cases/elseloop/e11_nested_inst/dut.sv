module dff(input clk, input [3:0] d, output logic [3:0] q);
  always_ff @(posedge clk) q <= d;
endmodule

module mid(input clk, input [3:0] d, output [3:0] q);
  dff u(.clk(clk), .d(d), .q(q));
endmodule

module dut #(parameter N = 2) (input clk, input [3:0] d,
                               output [N-1:0][3:0] q);
  logic [3:0] w;
  if (N == 0) begin assign q = '0; end
  else begin
    for (genvar i = 0; i < N; i++)
      begin : arr
        logic [3:0] t;
        assign t = d;
        mid r(.clk(clk), .d(t), .q(q[i]));
      end
  end
endmodule
