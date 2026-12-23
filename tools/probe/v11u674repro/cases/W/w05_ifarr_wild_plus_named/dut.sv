interface types;
  logic [3:0] v;
endinterface
interface pif2 (types t, types u);
  logic [3:0] d;
endinterface
module top (output logic [3:0] y);
  types t ();
  types u ();
  pif2 ps[2] (.u(u), .*);
  assign y = ps[1].d;
endmodule
