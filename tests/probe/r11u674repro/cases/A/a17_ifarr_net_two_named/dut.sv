interface J (input logic [3:0] x, input logic [3:0] z);
  logic [3:0] d;
endinterface
module top (input logic [3:0] w, input logic [3:0] v, output logic [3:0] y);
  J j[2] (.x(w), .z(v));
  assign y = j[0].d;
endmodule
