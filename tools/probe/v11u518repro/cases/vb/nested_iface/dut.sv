interface inner(); logic [7:0] v; endinterface
interface outer(); inner in[2](); endinterface
module top(input logic [7:0] x, output logic y); outer o[2](); assign o[1].in[0].v = x; assign y = o[1].in[0].v[3]; endmodule
