// two instances of a slice consumer, slices [0:1] and [2:3], inside a generate block
interface bus_if; logic v; logic r; modport rx(input v, output r); endinterface
module m2(bus_if.rx rx[2], output logic o);
  assign o = rx[0].v ^ rx[1].v;
  assign rx[0].r = rx[1].v; assign rx[1].r = rx[0].v;
endmodule
module top(input logic [3:0] a, output logic [1:0] o, output logic r0);
  bus_if b[4]();
  for (genvar g = 0; g < 4; g++) begin : gv assign b[g].v = a[g]; end
  m2 u0(.rx(b[0:1]), .o(o[0]));
  m2 u1(.rx(b[2:3]), .o(o[1]));
  assign r0 = b[3].r;
endmodule
