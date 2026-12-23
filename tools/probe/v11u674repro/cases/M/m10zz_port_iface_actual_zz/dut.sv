interface types;
  logic [3:0] v;
  modport mp (input v);
endinterface
interface pif (types t);
  logic [3:0] d;
  assign d = t.v;
endinterface
module zz (types t, output logic [3:0] y);
  pif p[2] (.t(t));
  assign y = p[1].d;
endmodule
module top (output logic [3:0] y);
  types t ();
  zz c (.t(t), .y(y));
endmodule
