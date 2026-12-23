module c(input clk, input [1:0] a, input [7:0] d, output logic [7:0] q);
  (* keep = 1, foo *) logic [7:0] m [4];
  always_ff @(posedge clk) begin m[a] <= d; q <= m[a]; end
endmodule
module dut(input clk, input [1:0] a, input [7:0] d, output logic [7:0] q1, q2);
  c u1(.clk(clk), .a(a), .d(d), .q(q1));
  c u2(.clk(clk), .a(a), .d(d), .q(q2));
endmodule
