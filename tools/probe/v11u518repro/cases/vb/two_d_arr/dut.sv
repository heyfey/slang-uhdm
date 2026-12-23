interface bif(); logic [7:0] v; endinterface
module top(input logic [7:0] a, output logic y); bif f[2][2](); assign f[1][0].v = a; assign y = f[1][0].v[2]; endmodule
