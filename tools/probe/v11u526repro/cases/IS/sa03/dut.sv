// a slice of a descending array [3:0], port without a modport, bounds via a parameter
interface bus_if; logic v; logic r; endinterface
module m2(bus_if rx[2], output logic o);
  assign o = rx[0].v | rx[1].v;
  assign rx[0].r = 1'b1; assign rx[1].r = 1'b0;
endmodule
module top(input logic a, b0, output logic o, o2, r0);
  localparam int L = 1;
  bus_if b[3:0]();
  assign b[3].v = a; assign b[2].v = b0; assign b[1].v = a; assign b[0].v = b0;
  m2 u(.rx(b[3:2]), .o(o));
  m2 u2(.rx(b[L:L-1]), .o(o2));
  assign r0 = b[3].r;
endmodule
