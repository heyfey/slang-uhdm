module top(input logic clk, input logic [3:0] d, output logic o);
  if (1) begin : g
    enum logic [1:0] {IDLE, RUN} st = RUN;
    logic q;
    always_comb q = (st == RUN) & d[0];
  end
  assign o = g.q;
endmodule
