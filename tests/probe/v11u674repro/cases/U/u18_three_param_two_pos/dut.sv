interface J #(parameter int A = 4, parameter int B = 1, parameter int C = 1) (input logic [3:0] x, input logic [3:0] z);
  logic [3:0] d;
  assign d = x ^ z;
endinterface
module top (input logic [3:0] w, input logic [3:0] v, output logic [3:0] y);
  J #(4, 2, 3) j[2] (w, v);
  assign y = j[0].d;
endmodule
