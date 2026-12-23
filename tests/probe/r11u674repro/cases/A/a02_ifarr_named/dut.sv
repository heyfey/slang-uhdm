interface types;
  logic [3:0] v;
endinterface
interface pif (types t);
  logic [3:0] d;
endinterface
module top (output logic [3:0] y);
  types t ();
  pif p[2] (.t(t));
  assign y = p[0].d;
endmodule
