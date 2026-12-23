module top #(
  parameter bit En = 1'b1,
  parameter int unsigned Rounds = 2,
  parameter logic [3:0] Mask = 4'h5
) (
  input  logic [3:0] x,
  input  logic       t,
  output logic [3:0] o,
  output logic       q
);
  logic w;
  logic [3:0] mw;
  assign w = t;
  assign mw = x;
  if (En) begin : g_on
    logic u;
    logic v;
    logic n;
    logic [1:0] hi;
    logic [1:0] lo;
    assign u = (|mw) & (|Rounds) & (&Mask);
    assign v = w ^ (^Mask) ^ (Rounds == 2);
    assign n = ~(|Rounds);
    assign {hi, lo} = mw;
    assign q = u | v | n;
    assign o = {lo, hi};
  end else begin : g_off
    assign q = w & (|Rounds);
    assign o = mw;
  end
  for (genvar i = 0; i < 2; i++) begin : g_f
    logic f;
    assign f = mw[i] & (|Rounds);
  end
endmodule
