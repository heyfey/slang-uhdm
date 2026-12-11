interface J3 (input logic [3:0] x, input logic [3:0] z, input logic [3:0] q);
  logic [3:0] d;
  assign d = x ^ z ^ q;
endinterface
module top (input logic [3:0] w, input logic [3:0] v, output logic [3:0] y);
  J3 j[2] (w, v, w);
  assign y = j[0].d;
endmodule
