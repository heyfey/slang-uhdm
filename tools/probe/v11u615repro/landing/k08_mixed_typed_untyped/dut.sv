module m #(parameter int T = 1, parameter A = 4, parameter [3:0] R = 2) (output logic [7:0] o); assign o = 8'd0; endmodule
module top; logic [7:0] o; m #(.T(2), .A(4'd5), .R(4'd3)) u(o); endmodule
