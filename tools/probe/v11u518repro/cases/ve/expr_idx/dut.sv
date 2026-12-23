interface bif(); logic v; logic [7:0] d; modport mp(output v, d); endinterface
module leaf(input logic [7:0] x, bif.mp o); assign o.v = 1; assign o.d = x; endmodule
module mid #(parameter int N = 2)(input logic [7:0] x, bif.mp arr[N]); leaf u(.x(x), .o(arr[N-1])); endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif ifs[2](); mid m(.x(x), .arr(ifs)); assign y = ifs[1].d; endmodule
