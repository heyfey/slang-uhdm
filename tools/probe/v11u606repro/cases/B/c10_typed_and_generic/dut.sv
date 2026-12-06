interface chan #(parameter int W = 16, parameter int D = 2);
  localparam int W2 = W * 2;
  logic [W-1:0] q;
  modport snd(output q);
endinterface
module sink (chan.snd b, interface a, output logic [b.W+a.W-1:0] z);
  assign z = 0;
endmodule
module dut (output logic [11:0] y);
  chan #(.W(8)) ch1();
  chan #(.W(4)) ch2();
  sink u(.b(ch2), .a(ch1), .z(y));
endmodule
