module top(c, o);
  input c;
  output signed [3:0] o;
  reg [3:0] o;
  always @(posedge c) o <= o + 4'd1;
endmodule
