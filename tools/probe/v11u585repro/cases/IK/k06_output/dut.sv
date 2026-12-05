interface bus;
  struct packed { logic [1:0] a; logic [5:0] b; } m;
  modport mp(output m);
endinterface
module ser(bus.mp p, output logic [7:0] o);
  assign p.m = 8'h5; assign o = 0;
endmodule
module top(output logic [7:0] o);
  bus i();
  ser u(.p(i), .o(o));
endmodule
