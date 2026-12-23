module top(input logic clk, input logic [3:0] d, output logic o);
  if (1) begin : outer
    for (genvar i = 0; i < 2; i++) begin : g
      enum {P, Q} st;
      assign st = d[i] ? Q : P;
    end
    enum logic [1:0] {X, Y} ov;
    assign ov = d[3] ? Y : X;
  end
  assign o = (outer.g[0].st == outer.g[1].st) ^ (outer.ov == outer.Y);
endmodule
