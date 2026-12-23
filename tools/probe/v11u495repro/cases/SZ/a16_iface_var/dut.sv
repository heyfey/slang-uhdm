interface a16_if #(parameter int N = 2) ();
  logic [3:0] d [N];
  wire  [3:0] w [N];
  logic [3:0] e [N+1];
endinterface
module a16_iface_var ();
  a16_if i0 ();
  a16_if #(.N(5)) i1 ();
endmodule
