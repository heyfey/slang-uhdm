// the same module instantiated twice: the counter is per parent instance
module sub #(parameter bit P = 1'b1) (input logic clk, input logic [1:0] d, output logic a, output logic b);
  if (P) begin
    if (P) begin
      always_ff @(posedge clk) a <= d[0];
    end
    if (P) begin
      always_ff @(posedge clk) b <= d[1];
    end
  end
endmodule
module dut(input logic clk, input logic [1:0] d, output logic [1:0] a, output logic [1:0] b);
  sub u0 (.clk(clk), .d(d), .a(a[0]), .b(b[0]));
  sub u1 (.clk(clk), .d(~d), .a(a[1]), .b(b[1]));
endmodule
