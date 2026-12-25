module top(a, b);
  input a;
  wire a;
  (* k = "v" *)
  output b;
  reg b;
  always @* b = a;
endmodule
