interface leaf(input logic clk, input logic a);
  logic v;
  assign v = a;
endinterface
interface wrap #(parameter N = 2) (input logic clk, input logic [3:0] d);
  logic [3:0] q;
  if (N == 0) begin assign q = d; end
  else begin
    for (genvar i = 0; i < N; i++) begin : arr
      leaf b(.clk(clk), .a(d[i]));
      assign q[i] = b.v;
    end
  end
endinterface
module dut(input logic clk, input logic [3:0] d, output logic [3:0] q);
  wrap w(.clk(clk), .d(d));
  assign q = w.q;
endmodule
