// § ifacePortArrElemConnSyntax518: verifier grid ve case local_and_port (tools/probe/v11u518repro/README.md)
interface bif(); logic v; logic [7:0] d; modport mp(output v, d); endinterface
module leaf(input logic [7:0] x, bif.mp o); assign o.v = 1; assign o.d = x; endmodule
module mid(input logic [7:0] x, bif.mp arr[2]); bif loc[2](); leaf u(.x(x), .o(arr[1])); leaf w(.x(x), .o(loc[1])); endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif ifs[2](); mid m(.x(x), .arr(ifs)); assign y = ifs[1].d; endmodule
