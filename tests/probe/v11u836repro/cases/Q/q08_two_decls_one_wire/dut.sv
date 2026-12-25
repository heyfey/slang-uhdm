module top(a, b, y);
  (* k1 = "x" *)
  input a;
  (* k2 = "y" *)
  input b;
  wire a, b;
  output y;
  assign y = a | b;
endmodule
