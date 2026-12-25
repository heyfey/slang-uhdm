module top(a, y);
  input a;
  wire a;
  (* keep = "true" *)
  output y;
  wire y;
  assign y = a;
endmodule
