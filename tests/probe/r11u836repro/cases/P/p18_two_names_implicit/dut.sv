module top(a, c, b);
  (* k = "v" *)
  input a, c;
  output b;
  wire b;
  assign b = a & c;
endmodule
