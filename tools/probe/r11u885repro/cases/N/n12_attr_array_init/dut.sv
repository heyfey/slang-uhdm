module top(input d, output y);
  (* dont_touch = "true" *) wire w [2] = '{1'b0, 1'b1};
  assign y = w[0] ^ d;
endmodule
