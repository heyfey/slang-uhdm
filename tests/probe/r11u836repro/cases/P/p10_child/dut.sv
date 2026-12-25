module sub(a, b);
  (* k = "v" *)
  input a;
  wire a;
  output b;
  wire b;
  assign b = a;
endmodule
module top(input x, output y);
  sub u(.a(x), .b(y));
endmodule
