module top(input clk, input d, input e, output q);
  (* dont_touch = "true" *) wire r = d & e;
  assign q = r;
endmodule
