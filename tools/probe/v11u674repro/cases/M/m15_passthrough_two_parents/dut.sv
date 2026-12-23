interface types;
  logic [3:0] v;
endinterface
interface pif (types t);
  logic [3:0] d;
  assign d = t.v;
endinterface
module ch (types t, output logic [3:0] y);
  pif p[2] (.t(t));
  assign y = p[1].d;
endmodule
module mid (output logic [3:0] y);
  types u ();
  ch c (u, y);
endmodule
module top (output logic [3:0] y, output logic [3:0] z);
  types t ();
  ch c (.t(t), .y(y));
  mid m (.y(z));
endmodule
