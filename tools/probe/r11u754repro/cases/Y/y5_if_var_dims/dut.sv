interface sel #(
  parameter int W = 8,
  parameter type T = logic [W-1:0],
  parameter int N = 2
);
  T [N-1:0] d;
endinterface
module top;
  sel s();
endmodule
