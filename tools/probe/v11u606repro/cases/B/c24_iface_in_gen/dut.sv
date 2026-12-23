interface chan #(parameter int W = 16, parameter int D = 2);
  localparam int W2 = W * 2;
  logic [W-1:0] q;
  modport snd(output q);
endinterface
module sink (chan.snd c, output logic [c.W-1:0] z);
  assign z = 0;
  assign c.q = '0;
endmodule
module dut (output logic [7:0] y);
  if (1) begin : g
    chan #(.W(8)) ch();
  end
  sink u(.c(g.ch), .z(y));
endmodule
