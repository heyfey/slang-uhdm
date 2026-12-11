interface types;
  logic [3:0] v;
  modport mp (input v);
endinterface
interface pif (types t);
  logic [3:0] d;
  assign d = t.v;
endinterface
module top (output logic [3:0] y);
  types ta [2] ();
  pif p[2] (.t(ta[1]));
  assign y = p[0].d;
endmodule
