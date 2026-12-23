module top(input logic clk, input logic [3:0] d, output logic o);
  if (1) begin : g
    enum logic [1:0] {IDLE, RUN, DONE} st;
    enum logic {LO, HI} lv;
    always_ff @(posedge clk) st <= d[0] ? RUN : IDLE;
    assign lv = d[1] ? HI : LO;
  end
  assign o = (g.st == g.RUN) ^ (g.lv == g.HI);
endmodule
