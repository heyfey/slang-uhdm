typedef struct packed { logic [3:0] f; logic [3:0] g; } st_t;
module dff(input clk, input [3:0] d, input [3:0] e, input [3:0] k, input [3:0] m, output logic [3:0] q);
  always_ff @(posedge clk) q <= d ^ e ^ k ^ m;
endmodule

module dut #(parameter N = 2) (input clk, input [3:0] d,
                               output [N-1:0][3:0] q);
  logic [3:0] w;
  if (N == 0) begin assign q = '0; end
  else begin
    for (genvar i = 0; i < N; i++)
      begin : arr
        logic [3:0] t;
        st_t s;
        assign t = d;
        assign s = {t, d};
        dff r(.clk(clk), .d(t & d), .e({t[1:0], w[1:0]}), .k(s.f), .m(w), .q(q[i]));
      end
  end
endmodule
