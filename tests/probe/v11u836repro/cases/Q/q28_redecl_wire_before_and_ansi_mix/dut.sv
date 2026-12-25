module top(a, b, y);
  (* ka = "1" *) input a;
  (* kb = "2" *) input b;
  wire a;
  output y;
  assign y = a ^ b;
endmodule
