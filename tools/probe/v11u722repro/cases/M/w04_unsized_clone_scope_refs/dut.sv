module cl #(parameter int N = 2) (input logic clk, input logic en, input logic [7:0] d, output logic [7:0] q [3], output logic [7:0] m);
  logic [7:0] mod_a, mod_b;
  assign mod_b = d;
  assign mod_a = en ? mod_b : '0;
  assign m = mod_a;
  for (genvar k = 0; k < N; k++) begin : g
    logic [7:0] a, b, c, e, f, h;
    logic [7:0] cnt_q, cnt_d;
    assign b = d + 8'(k);
    assign a = en ? b : '0;
    assign c = en ? '1 : b;
    assign e = b + 1;
    assign f = en ? b : 8'h00;
    assign h = en ? mod_b : '0;
    assign cnt_d = (cnt_q == '1) ? '0 : cnt_q + 1'b1;
    always_ff @(posedge clk) cnt_q <= cnt_d;
    always_comb begin
      if (en) q[k] = a ^ c ^ e ^ f ^ h ^ cnt_q;
      else q[k] = '0;
    end
    if (k == 0) begin : inner
      logic [7:0] x, y;
      assign y = b;
      assign x = en ? y : '0;
      assign q[2] = en ? x : (b | '0);
    end
  end
endmodule
module top (input logic clk, input logic en, input logic [7:0] d, output logic [7:0] q0 [3], q1 [3], output logic [7:0] m0, m1);
  cl c0 (.clk(clk), .en(en), .d(d), .q(q0), .m(m0));
  cl #(.N(1)) c1 (.clk(clk), .en(en), .d(d), .q(q1), .m(m1));
endmodule
