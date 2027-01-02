module top(input a, output b);
  s u(.a(a), .b(b));
endmodule
module s(input a, output b);
  integer iv;
  assign #(iv) b = a;
endmodule
