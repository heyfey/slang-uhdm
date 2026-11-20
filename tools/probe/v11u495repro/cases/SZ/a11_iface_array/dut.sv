interface a11_if #(parameter int W = 4) ();
  logic [W-1:0] d;
  modport m (input d);
endinterface
module a11_child #(parameter int R = 2) (a11_if.m p [R]);
endmodule
module a11_iface_array #(parameter int K = 3) ();
  localparam int L = K - 1;
  a11_if ia [K] ();
  a11_if ib [L] ();
  a11_child #(.R(3)) c0 (.p(ia));
  a11_child #(.R(L)) c1 (.p(ib));
endmodule
