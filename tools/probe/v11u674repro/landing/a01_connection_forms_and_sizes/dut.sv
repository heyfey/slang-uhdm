interface types;
  logic [3:0] v;
endinterface
interface pif (types t);
  logic [3:0] d;
endinterface
interface pif2 (types t, types u);
  logic [3:0] d;
endinterface
module top (output logic [3:0] y);
  types t ();
  types ta [2] ();
  pif pn[2] (.t(t));
  pif ps[2] (.*);
  pif p3[3] (t);
  pif pe[2] (ta[0]);
  pif2 pt[2] (.t(t), .u(ta[1]));
  pif pm[2][2] (t);
  assign y = pn[0].d ^ ps[1].d ^ p3[2].d ^ pe[0].d ^ pt[1].d ^ pm[1][0].d;
endmodule
