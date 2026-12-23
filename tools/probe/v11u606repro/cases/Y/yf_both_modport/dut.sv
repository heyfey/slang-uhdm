interface chan #(parameter int W = 16);
  logic [W-1:0] q;
  modport snd(output q);
endinterface
module sink (chan.snd c, output logic [c.W*2-1:0] z);
  assign z = 0;
endmodule
module mid (chan.snd c);
  sink u(.c(c), .z());
endmodule
module dut (output logic [7:0] y);
  chan #(.W(8)) ch();
  mid m(.c(ch));
  assign y = 0;
endmodule
