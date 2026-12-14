package pk;
  parameter int PP = 6;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t PS = '{a: 4'd3, b: 4'd9};
endpackage
module chk #(parameter int W = 4, parameter logic [7:0] SEED = 8'h5A, parameter pk::s_t CFG = pk::PS)
  (input logic clk, input logic [7:0] d, output logic [7:0] q, output logic [7:0] r);
  localparam int LW = W + 1;
  logic [7:0] top_v;
  always_comb begin
    top_v = d;
    assert (W > 0);
    if (SEED == 8'h00) top_v = 8'h01;
  end
  initial assert (SEED != 8'h00);
  for (genvar k = 0; k < 2; k++) begin : g
    localparam int GL = k + W;
    logic [7:0] v;
    always_comb begin
      v = d + 8'(k);
      assert (SEED != 8'h00) else $error("seed");
      assume (LW < 16);
      cover (GL == W);
      assert (CFG.a != 4'd0);
      assert (SEED[3:0] != 4'h0);
      assert (pk::PP > k);
      if (SEED == 8'hFF) v = 8'h00;
      case (W) 4: v = v ^ 8'h01; default: ; endcase
    end
    initial begin
      assert (W == 4 || W == 8);
      if (GL > 100) $display("big %0d %0d", GL, SEED);
      for (int j = 0; j < LW; j++) assert (j < W + 2);
    end
    final assert (SEED + W > 0);
    always_ff @(posedge clk) begin
      assert (W != 0);
      if (W == 4) q <= v;
    end
    if (k == 0) begin : inner
      initial assert (GL == W);
      always_comb assert final (SEED != 8'h01);
    end
  end
  assign r = g[0].v ^ g[1].v ^ top_v;
endmodule
module top (input logic clk, input logic [7:0] d, output logic [7:0] q0, q1, r0, r1);
  chk c0 (.clk(clk), .d(d), .q(q0), .r(r0));
  chk #(.W(8), .SEED(8'h3C)) c1 (.clk(clk), .d(d), .q(q1), .r(r1));
endmodule
