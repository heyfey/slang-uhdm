module top(input logic [3:0] a, b, output logic [3:0] o);
let sum(x, y) = x + y;
assign o = sum(a, b);
endmodule
