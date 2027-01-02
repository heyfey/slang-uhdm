module top(input clk, input d, output q);
  (* dont_touch = "true" *) wire r = 1'd0;
  assign q = r;
endmodule
