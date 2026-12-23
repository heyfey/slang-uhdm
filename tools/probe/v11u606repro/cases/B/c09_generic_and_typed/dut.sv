interface chan #(parameter int W = 16, parameter int D = 2);
  localparam int W2 = W * 2;
  logic [W-1:0] q;
  modport snd(output q);
endinterface
module sink (interface a, chan.snd b, output logic [a.W+b.W-1:0] z);
  assign z = 0;
endmodule
module dut (output logic [11:0] y);
  chan #(.W(8)) ch1();
  chan #(.W(4)) ch2();
  sink u(.a(ch1), .b(ch2), .z(y));
endmodule
