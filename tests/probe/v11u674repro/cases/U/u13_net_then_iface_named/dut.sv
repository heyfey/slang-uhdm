interface types;
  logic [3:0] v;
endinterface
interface pif (input logic [3:0] w, types t);
  logic [3:0] d;
endinterface
module top (input logic [3:0] w, output logic [3:0] y);
  types t ();
  pif p[2] (.w(w), .t(t));
  assign y = p[1].d;
endmodule
