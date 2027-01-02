module top(input clk, input d, output q);
  (* dont_touch = "true" *) wire r = d;
  assign q = r;
endmodule
