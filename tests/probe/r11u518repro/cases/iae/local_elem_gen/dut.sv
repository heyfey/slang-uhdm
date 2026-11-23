// § ifacePortArrElemConnSyntax518: grid iae case local_elem_gen (tools/probe/r11u518repro/README.md)
interface bif(); logic v; logic [7:0] d; modport mp(output v, d); endinterface
module leaf(input logic [7:0] x, bif.mp o); assign o.v = 1; assign o.d = x; endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif ifs[2]();
  for (genvar i = 0; i < 2; ++i) begin : g leaf u(.x(x), .o(ifs[i])); end
  assign y = ifs[1].d; endmodule
