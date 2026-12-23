interface types;
  logic [3:0] v;
endinterface
interface pif (types t);
  logic [3:0] d;
endinterface
module m (types t, output logic [3:0] o);
  assign o = t.v;
endmodule
module top (output logic [3:0] y, output logic [3:0] z);
  types t ();
  pif p[2] (t);
  m u (t, z);
  assign y = p[0].d;
endmodule
