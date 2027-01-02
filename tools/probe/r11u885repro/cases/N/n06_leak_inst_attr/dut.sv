module sub(input a);
endmodule
module top(input clk, input d, output q);
  (* KEEP = "TRUE" *)
  sub u(.a(d));
  reg r;
  always @(posedge clk) r <= d;
  assign q = r;
endmodule
