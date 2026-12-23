interface types;
  logic [3:0] v;
endinterface
interface pif (types t);
  logic [3:0] d;
endinterface
module m (types t, output logic [3:0] o);
  assign o = t.v;
endmodule
module top (output logic [3:0] y [2]);
  types t ();
  m u[2] (t, y);
endmodule
