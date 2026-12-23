interface types;
  logic [3:0] v;
endinterface
interface pif (types t, input logic [3:0] x);
  logic [3:0] d;
endinterface
module top (input logic [3:0] w, output logic [3:0] y);
  types t ();
  pif p[2] (.t(t), .x(w));
  assign y = p[0].d;
endmodule
