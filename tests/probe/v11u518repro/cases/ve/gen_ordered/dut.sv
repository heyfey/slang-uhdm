// § ifacePortArrElemConnSyntax518: verifier grid ve case gen_ordered (tools/probe/v11u518repro/README.md)
interface bif(); logic v; logic [7:0] d; modport mp(output v, d); endinterface
module leaf(input logic [7:0] x, bif.mp o); assign o.v = 1; assign o.d = x; endmodule
module mid(input logic [7:0] x, bif.mp arr[3]);
  for (genvar i = 0; i < 3; i++) begin : g leaf u(x, arr[i]); end
endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif ifs[3](); mid m(.x(x), .arr(ifs)); assign y = ifs[2].d; endmodule
