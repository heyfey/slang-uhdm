interface bus;
  logic a, b;
endinterface
module sub (bus iface [3:2]);
  assign iface[2].a = iface[3].b;
endmodule
module top;
  bus iface [1:0] ();
  sub inst (iface);
endmodule
