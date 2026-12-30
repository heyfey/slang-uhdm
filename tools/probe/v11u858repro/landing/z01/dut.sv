module top(input logic clk, input logic [7:0] a, input logic [7:0] b, output logic [7:0] y, output wire z);
  wire [7:0] w;
  logic [3:0] v;
  ghost_add u0 (.clk(clk), .x(a), .y(b), .s(w));
  ghost_add u1 (.clk(clk), .x(w), .y(a[3:0]), .s(y));
  ghost_sel #(8) u2 (.d({a[0], b[7]}), .q(v), .e(a & b));
  ghost_sel #(.W(4)) u3 (.d(v[1]), .q(z), .e());
endmodule
