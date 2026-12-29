module top(c, o);
  input c;
  output [3:0] o;
  reg signed [3:0] o;
  always @(posedge c) o <= o + 4'd1;
endmodule
module wrap(input c, output [3:0] o1, o2);
  top u1(c, o1);
  top u2(c, o2);
endmodule
