interface chan #(parameter int W = 16, parameter int D = 2);
  localparam int W2 = W * 2;
  logic [W-1:0] q;
  modport snd(output q);
endinterface
module sink (chan.snd c, output logic [c.W-1:0] z);
  assign z = 0;
  assign c.q = '0;
endmodule
module dut (output logic [7:0] y, output logic [7:0] y2);
  chan #(.W(8)) ch1();
  chan #(.W(8)) ch2();
  sink u1(.c(ch1), .z(y));
  sink u2(.c(ch2), .z(y2));
endmodule
