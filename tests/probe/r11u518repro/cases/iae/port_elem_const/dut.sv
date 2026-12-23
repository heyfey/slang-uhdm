// § ifacePortArrElemConnSyntax518: grid iae case port_elem_const (tools/probe/r11u518repro/README.md)
interface bif(); logic v; logic [7:0] d; modport mp(output v, d); endinterface
module leaf(input logic [7:0] x, bif.mp o); assign o.v = 1; assign o.d = x; endmodule
module mid(input logic [7:0] x, bif.mp arr[2]);
  leaf u0(.x(x), .o(arr[0])); leaf u1(.x(x), .o(arr[1]));
endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif ifs[2](); mid m(.x(x), .arr(ifs)); assign y = ifs[1].d; endmodule
