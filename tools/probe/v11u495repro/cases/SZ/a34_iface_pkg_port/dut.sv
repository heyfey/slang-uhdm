package a34_pkg;
  parameter int NP = 3;
endpackage
interface a34_if ();
  logic d;
  modport m (input d);
endinterface
module a34_child import a34_pkg::*; (a34_if.m p [NP], a34_if.m q [a34_pkg::NP - 1]);
endmodule
module a34_iface_pkg_port ();
  a34_if ia [3] ();
  a34_if ib [2] ();
  a34_child c (.p(ia), .q(ib));
endmodule
