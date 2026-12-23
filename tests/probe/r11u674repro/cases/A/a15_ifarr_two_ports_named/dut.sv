interface types;
  logic [3:0] v;
endinterface
interface pif (types t, types u);
  logic [3:0] d;
endinterface
module top (output logic [3:0] y);
  types t ();
  types w ();
  pif p[2] (.t(t), .u(w));
  assign y = p[0].d;
endmodule
