interface bif(); logic [7:0] v; endinterface
module top(input logic [7:0] a, output logic y); bif f[2](); assign f[1].v = a; assign y = f['d1].v[3]; endmodule
