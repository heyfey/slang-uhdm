interface J #(parameter int W = 4) (input logic [3:0] x, input logic [3:0] z);
  logic [3:0] d;
  assign d = x ^ z;
endinterface
module top (input logic [3:0] w, input logic [3:0] v, output logic [3:0] y);
  J j[2] (4'h3, 4'h5);
  assign y = j[0].d;
endmodule
