interface types;
  logic [3:0] v;
endinterface
interface pif (types t);
  logic [3:0] d;
endinterface
module top (output logic [3:0] y);
  types t ();
  pif pn[2] (.t(t));
  pif ps[2] (.t(t));
  assign y = ps[1].d;
endmodule
