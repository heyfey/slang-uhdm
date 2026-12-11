interface types;
  logic [3:0] v;
  modport mp (input v);
endinterface
interface pif (types t);
  logic [3:0] d;
  assign d = t.v;
endinterface
module leaf (types t, output logic [3:0] y);
  pif p[2] (.t(t));
  assign y = p[1].d;
endmodule
module mid (types t, output logic [3:0] y);
  types u ();
  pif p[2] (.t(u));
  leaf l (.t(t), .y(y));
endmodule
module top (output logic [3:0] y);
  types t ();
  pif p[2] (.t(t));
  mid m (.t(t), .y(y));
endmodule
