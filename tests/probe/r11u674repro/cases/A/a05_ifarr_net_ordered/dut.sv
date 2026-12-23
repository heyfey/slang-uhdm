interface J (input logic [3:0] x);
  logic [3:0] d;
endinterface
module top (input logic [3:0] w, output logic [3:0] y);
  J j[2] (w);
  assign y = j[0].d;
endmodule
