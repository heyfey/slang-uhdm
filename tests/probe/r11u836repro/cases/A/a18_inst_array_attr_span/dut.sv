module sub(input a, output b);
  assign b = a;
endmodule
module top(input x, output [1:0] y);
  (* k = 1 *)
  sub u[1:0](.a(x), .b(y));
endmodule
