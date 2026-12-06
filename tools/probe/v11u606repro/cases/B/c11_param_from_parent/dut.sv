interface chan #(parameter int W = 16, parameter int D = 2);
  localparam int W2 = W * 2;
  logic [W-1:0] q;
  modport snd(output q);
endinterface
module sink (chan.snd c, output logic [c.W-1:0] z);
  assign z = 0;
  assign c.q = '0;
endmodule
module dut #(parameter int P = 6) (output logic [5:0] y);
  chan #(.W(P)) ch();
  sink u(.c(ch), .z(y));
endmodule
