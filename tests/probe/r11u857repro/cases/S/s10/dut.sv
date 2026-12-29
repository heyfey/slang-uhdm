module top(o, c);
  output signed o;
  input c;
  reg o;
  always @(posedge c) o <= ~o;
endmodule
