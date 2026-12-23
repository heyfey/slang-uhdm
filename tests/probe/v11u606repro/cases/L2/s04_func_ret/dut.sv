interface chan #(parameter int W = 16, parameter int D = 2);
  localparam int W2 = W * 2;
  logic [W-1:0] q;
  modport snd(output q);
endinterface
module sink (chan.snd c, input wire [3:0] a);
  function automatic logic [c.W-1:0] fn(input logic [3:0] i);
    fn = i;
  endfunction
  logic [7:0] r;
  assign r = fn(a);
  assign c.q = '0;
endmodule
module dut (output logic [7:0] y);
  chan #(.W(8), .D(3)) ch();
  sink u(.c(ch), .a(4'h1));
  assign y = ch.q;
endmodule
