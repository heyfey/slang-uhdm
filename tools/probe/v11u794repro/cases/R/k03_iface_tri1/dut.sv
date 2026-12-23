`default_nettype tri1
interface bif(input logic clk);
  logic d;
endinterface
interface hold;
  assign z = 1'b0;
endinterface
module top;
  bif b(ck);
  hold h();
endmodule
`default_nettype wire
