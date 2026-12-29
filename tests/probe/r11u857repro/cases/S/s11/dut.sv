module top(o, c);
  output o;
  input c;
  reg signed o;
  always @(posedge c) o <= ~o;
endmodule
