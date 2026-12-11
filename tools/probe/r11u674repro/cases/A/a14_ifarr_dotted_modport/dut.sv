interface types;
  logic [3:0] v;
  modport mp (input v);
endinterface
interface pif (types.mp t);
  logic [3:0] d;
endinterface
module top (output logic [3:0] y);
  types t ();
  pif p[2] (t.mp);
  assign y = p[0].d;
endmodule
