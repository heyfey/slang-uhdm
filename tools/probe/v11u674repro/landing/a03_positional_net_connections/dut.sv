interface J (input logic [3:0] x, input logic [3:0] z);
  logic [3:0] d;
endinterface
interface J3 (input logic [3:0] x, input logic [3:0] z, input logic q);
  logic [3:0] d;
endinterface
interface J1 (input logic [3:0] x);
  logic [3:0] d;
endinterface
interface JP #(parameter int W = 4) (input logic [W-1:0] x, input logic [W-1:0] z);
  logic [W-1:0] d;
endinterface
module top (input logic [3:0] w, input logic [3:0] v, input logic q, output logic [3:0] y);
  J j[2] (w, v);
  J jr[1:0] (w, v);
  J ja[0:1] (w, v);
  J3 j3[2] (w, v, q);
  J1 j1[2] (w);
  JP #(4) jp[2] (w, v);
  J jn[2] (.x(w), .z(v));
  assign y = j[0].d ^ jr[1].d ^ ja[0].d ^ j3[1].d ^ j1[0].d ^ jp[1].d ^ jn[0].d;
endmodule
