module sub(input a);
endmodule
module top(input a, output z);
  (* keep = "yes" *) sub u(.a(a));
  wire q;
  assign z = q;
endmodule
