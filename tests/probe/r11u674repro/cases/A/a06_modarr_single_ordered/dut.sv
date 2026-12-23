interface types;
  logic [3:0] v;
endinterface
interface pif (types t);
  logic [3:0] d;
endinterface
module m (types t);
endmodule
module top (output logic [3:0] y);
  types t ();
  m u[2] (t);
  assign y = t.v;
endmodule
