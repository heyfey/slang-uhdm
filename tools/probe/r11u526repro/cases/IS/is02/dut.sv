// interface-array slice [1:2] and a second named slice, positional actual
interface bus_if; logic v; endinterface
module m2(bus_if rx[2], output logic o);
  assign o = rx[0].v & rx[1].v;
endmodule
module top(input logic a, b0, c, output logic o1, o2);
  bus_if b[3]();
  assign b[0].v = a; assign b[1].v = b0; assign b[2].v = c;
  m2 u1(b[1:2], o1);
  m2 u2(.rx(b[0:1]), .o(o2));
endmodule
