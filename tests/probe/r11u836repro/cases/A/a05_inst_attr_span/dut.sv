module sub(input a, output b);
  assign b = a;
endmodule
module top(input x, output y);
  (* k = 1 *)
  sub u(.a(x), .b(y));
endmodule
