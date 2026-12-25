module top(a, b);
  input a;
  wire a;
  (* k = "v" *)
  output reg b;
  always @* b = a;
endmodule
