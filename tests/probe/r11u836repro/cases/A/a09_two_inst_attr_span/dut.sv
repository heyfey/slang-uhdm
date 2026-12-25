module sub(input a, output b);
  assign b = a;
endmodule
module top(input x, output y, output z);
  (* k = 1 *)
  sub u1(.a(x), .b(y)),
      u2(.a(x), .b(z));
endmodule
