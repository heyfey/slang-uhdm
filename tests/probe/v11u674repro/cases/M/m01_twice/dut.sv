interface types;
  logic [3:0] v;
  modport mp (input v);
endinterface
interface pif (types t);
  logic [3:0] d;
  assign d = t.v;
endinterface
module top (output logic [3:0] y);
  types t ();
  pif p[2] (.t(t));
  pif q[3] (.t(t));
  assign y = p[0].d ^ q[2].d;
endmodule
