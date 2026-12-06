interface chan #(parameter int W = 16, parameter int D = 2);
  localparam int W2 = W * 2;
  logic [W-1:0] q;
  modport snd(output q);
endinterface
module leaf (chan.snd c, output logic [c.W-1:0] z);
  assign z = 0;
  assign c.q = '0;
endmodule
module mid (chan.snd c, output logic [7:0] z);
  leaf l(.c(c), .z(z));
endmodule
module upper (chan.snd c, output logic [7:0] z);
  mid m(.c(c), .z(z));
endmodule
module dut (output logic [7:0] z);
  chan #(.W(8)) c();
  upper u(.c(c), .z(z));
endmodule
