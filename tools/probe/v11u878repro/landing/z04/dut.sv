// landing 878 z04: an interface array and its users, an attribute on a port connection
interface bus_if ();
  logic req;
  logic ack;
  modport m (output req, input ack);
  modport s (input req, output ack);
endinterface
module drv (bus_if.m p, input en);
  assign p.req = en;
endmodule
module rcv (bus_if.s p);
  assign p.ack = p.req;
endmodule
module top (input [1:0] en);
  bus_if b [1:0] ();
  drv d0 (.p(b[0]), (* keep *) .en(en[0]));
  drv d1 (b[1], (* mark = 1 *) en[1]);
  rcv r [1:0] (.p(b));
endmodule
