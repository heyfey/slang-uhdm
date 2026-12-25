module top(.p({a, b}), y);
  (* k = "v" *)
  input a, b;
  wire a, b;
  output y;
  assign y = a ^ b;
endmodule
