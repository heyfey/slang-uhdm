interface bif(); logic [7:0] v; function automatic logic b3(); return v[3]; endfunction endinterface
module top(input logic [7:0] a, output logic y, output logic z); bif f[2](); assign f[1].v = a; assign y = f[1].b3(); assign z = f[1].v[3]; endmodule
