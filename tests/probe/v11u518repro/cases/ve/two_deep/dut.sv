// § ifacePortArrElemConnSyntax518: verifier grid ve case two_deep (tools/probe/v11u518repro/README.md)
interface bif(); logic v; logic [7:0] d; modport mp(output v, d); endinterface
module leaf(input logic [7:0] x, bif.mp o); assign o.v = 1; assign o.d = x; endmodule
module mid(input logic [7:0] x, bif.mp q); leaf u(.x(x), .o(q)); endmodule
module up(input logic [7:0] x, bif.mp arr[2]); mid k(.x(x), .q(arr[0])); endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif ifs[2](); up m(.x(x), .arr(ifs)); assign y = ifs[0].d; endmodule
