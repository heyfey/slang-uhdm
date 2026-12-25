module sub(a, y);
  (* k = "s" *)
  input a;
  wire a;
  output y;
  assign y = a;
endmodule
module top(a, y);
  (* k = "t" *)
  input a;
  wire a;
  output y;
  sub u(.a(a), .y(y));
endmodule
