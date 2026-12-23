interface types;
  logic [3:0] v;
endinterface
interface pif #(parameter int W = 4) (types t, input logic [W-1:0] x);
  logic [W-1:0] d;
endinterface
module top (input logic [3:0] w, output logic [3:0] y);
  types t ();
  pif pa[2] (.t(t), .x(w));
  pif #(.W(4)) pb[2] (.t(t), .x(w));
  pif pc[2] (t, w);
  assign y = pa[0].d ^ pb[1].d ^ pc[0].d;
endmodule
