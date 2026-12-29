module top(input clk, input i, output q);
generate
  (* keep *) wire a;
  assign a = i;
  assign q = a;
endgenerate
endmodule
