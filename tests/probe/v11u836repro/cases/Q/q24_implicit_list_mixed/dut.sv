module top(a, b, y);
  (* k = "v" *)
  input a, b;
  wire b;
  output y;
  assign y = a & b;
endmodule
