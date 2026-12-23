module cnt (input logic clk, input logic [7:0] d);
  logic [63:0] ctr [4];
  logic [15:0] sml [2][3];
  always_ff @(posedge clk) begin
    ctr[0] <= ctr[0] + 64'(d);
    sml[0][0] <= {d, d};
  end
endmodule
module wrap (input logic clk, input logic [7:0] d);
  cnt u_c (.clk, .d);
endmodule
module sink (input logic [31:0] a, input logic [7:0] b);
endmodule
module top (input logic clk, input logic [7:0] d, output logic [31:0] lo, output logic [31:0] hi, output logic [7:0] s, output logic [3:0] g);
  wrap u_w (.clk, .d);
  cnt  u_d (.clk, .d);
  assign lo = u_w.u_c.ctr[3][31:0];
  assign hi = u_w.u_c.ctr[3][63:32];
  assign s  = u_d.sml[1][2][7:0];
  for (genvar i = 0; i < 4; i++) begin : g_i
    assign g[i] = ^u_d.ctr[i][7:0];
  end
  sink u_s (.a(u_d.ctr[2][47:16]), .b(u_w.u_c.sml[0][1][15:8]));
  logic [15:0] whole;
  assign whole = u_d.sml[1][0];
  logic one;
  assign one = u_d.ctr[1][5];
endmodule
