module top();
logic [3:0] a, b;
logic [3:0] d;
let sum(x, y) = x + y;
initial d = sum(a, b);
endmodule
