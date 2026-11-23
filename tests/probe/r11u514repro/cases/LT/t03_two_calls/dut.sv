module top();
logic [3:0] a, b, c;
logic [3:0] d, e;
let sum(x, y) = x + y;
initial begin
  d = sum(a, b);
  e = sum(b, c);
end
endmodule
