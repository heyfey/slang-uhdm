module sub(a, b);
  (* k = "v" *)
  input a;
  wire a;
  output b;
  wire b;
  assign b = a;
endmodule
module top(input x, output y, output z);
  sub u1(.a(x), .b(y));
  sub u2(.a(x), .b(z));
endmodule
