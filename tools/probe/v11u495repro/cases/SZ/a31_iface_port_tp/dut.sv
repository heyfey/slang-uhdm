interface a31_if ();
  logic d;
  modport m (input d);
endinterface
module a31_child #(parameter type T = logic [15:0], parameter int K = $bits(T) / 8) (a31_if.m p [$bits(T)/8], a31_if.m q [K]);
endmodule
module a31_iface_port_tp ();
  a31_if ia [2] ();
  a31_if ib [3] ();
  a31_child c0 (.p(ia), .q(ia));
  a31_child #(.T(logic [23:0])) c1 (.p(ib), .q(ib));
endmodule
