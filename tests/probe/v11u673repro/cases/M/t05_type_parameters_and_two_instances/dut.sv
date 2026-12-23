module ch #(parameter type T = logic [11:0]) (output int r);
  initial begin
    r = 0;
    if (type(T) == type(T)) r = 1;
    if (type(T) == type(logic [11:0])) r = 2;
    if (type(logic [11:0]) == type(T)) r = 3;
  end
endmodule
module top(output int a, output int b);
  ch u0(.r(a));
  ch #(.T(int)) u1(.r(b));
endmodule
