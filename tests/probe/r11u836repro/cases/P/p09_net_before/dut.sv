module top(a, b);
  wire a;
  (* k = "v" *)
  input a;
  output b;
  wire b;
  assign b = a;
endmodule
