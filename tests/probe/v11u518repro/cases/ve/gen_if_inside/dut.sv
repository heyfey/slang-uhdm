// § ifacePortArrElemConnSyntax518: verifier grid ve case gen_if_inside (tools/probe/v11u518repro/README.md)
interface bif(); logic v; logic [7:0] d; modport mp(output v, d); endinterface
module leaf(input logic [7:0] x, bif.mp o); assign o.v = 1; assign o.d = x; endmodule
module mid #(parameter bit E = 1)(input logic [7:0] x, bif.mp arr[2]);
  if (E) begin : on leaf u(.x(x), .o(arr[1])); end
endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif ifs[2](); mid m(.x(x), .arr(ifs)); assign y = ifs[1].d; endmodule
