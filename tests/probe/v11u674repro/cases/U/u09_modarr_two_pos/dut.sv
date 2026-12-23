module M (input logic [3:0] x, input logic [3:0] z, output logic [3:0] d);
  assign d = x ^ z;
endmodule
module top (input logic [3:0] w, input logic [3:0] v, output logic [3:0] y);
  logic [3:0] d [2];
  M m[2] (w, v, );
  assign y = w;
endmodule
