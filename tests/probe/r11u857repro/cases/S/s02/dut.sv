module top(o, c);
  output signed [7:0] o;
  input c;
  reg [7:0] o;
  always @(posedge c) o <= o >> 1;
endmodule
