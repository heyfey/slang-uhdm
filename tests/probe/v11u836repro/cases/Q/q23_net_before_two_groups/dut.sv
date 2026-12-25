module top(a, y);
  wire a;
  (* k1 *) (* k2 = 2 *)
  input a;
  output y;
  assign y = a;
endmodule
