interface types;
  logic [3:0] v;
endinterface
interface pif #(parameter int W = 4) (types t);
  logic [W-1:0] d;
  assign d = t.v;
endinterface
module top (output logic [3:0] y);
  types t ();
  pif #(.W(4)) p[2] (.t(t));
  assign y = p[0].d;
endmodule
