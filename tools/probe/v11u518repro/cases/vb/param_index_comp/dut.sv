interface bif(); logic [7:0] v; endinterface
module top #(parameter int P = 1)(input logic [7:0] a, output logic y); bif f[2](); assign f[P].v = a; assign y = f[P].v[3]; endmodule
