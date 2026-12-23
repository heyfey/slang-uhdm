// interface-array slice [0:1] as a named actual of an interface-array port
interface bus_if; logic v; logic r; modport rx(input v, output r); endinterface
module m2(bus_if.rx rx[2], output logic o);
  assign o = rx[0].v ^ rx[1].v;
  assign rx[0].r = 1'b1; assign rx[1].r = 1'b0;
endmodule
module top(input logic a, b0, output logic o, r0);
  bus_if b[3]();
  assign b[0].v = a; assign b[1].v = b0;
  m2 u(.rx(b[0:1]), .o(o));
  assign r0 = b[0].r;
endmodule
