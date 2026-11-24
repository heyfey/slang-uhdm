// a slice [2:3] of a 4-element array declared [0:3], ordered connection
interface bus_if; logic v; logic r; modport rx(input v, output r); endinterface
module m2(bus_if.rx rx[2], output logic o);
  assign o = rx[0].v ^ rx[1].v;
  assign rx[0].r = 1'b1; assign rx[1].r = 1'b0;
endmodule
module top(input logic a, b0, output logic o, r0);
  bus_if b[0:3]();
  assign b[2].v = a; assign b[3].v = b0;
  m2 u(b[2:3], o);
  assign r0 = b[2].r;
endmodule
