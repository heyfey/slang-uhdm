module sub(a);
  input signed [3:0] a;
endmodule
module top;
  logic signed [3:0] a;
  sub u(.a(a));
endmodule
