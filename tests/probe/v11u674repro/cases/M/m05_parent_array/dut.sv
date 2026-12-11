interface types;
  logic [3:0] v;
  modport mp (input v);
endinterface
interface pif (types t);
  logic [3:0] d;
  assign d = t.v;
endinterface
module ch (output logic [3:0] y);
  types t ();
  pif p[2] (.t(t));
  assign y = p[1].d;
endmodule
module top (output logic [3:0] y [2]);
  ch c[2] (.y(y));
endmodule
