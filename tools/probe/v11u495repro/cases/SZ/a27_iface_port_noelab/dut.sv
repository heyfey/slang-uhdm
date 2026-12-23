interface a27_if ();
  logic d;
  modport m (input d);
endinterface
module a27_child #(parameter int R = 2) (a27_if.m p [R], a27_if.m q [R*2]);
endmodule
module a27_iface_port_noelab ();
  a27_if ia [2] ();
  a27_if ib [4] ();
  a27_child c0 (.p(ia), .q(ib));
endmodule
