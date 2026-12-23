interface chan #(parameter int W = 16, parameter int D = 2);
  localparam int W2 = W * 2;
  logic [W-1:0] q;
  modport snd(output q);
endinterface
module sink (chan.snd c, output logic [c.W*2-1:0] z);
  assign z = 0;
endmodule
module dut (output logic [7:0] y);
  chan #(.W(8), .D(3)) ch();
  sink u(.c(ch), .z());
  chan #(.W(4)) ch2();
  sink u2(.c(ch2), .z());
  assign y = 0;
endmodule
