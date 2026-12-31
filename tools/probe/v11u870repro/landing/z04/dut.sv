module top(input logic clk);
  int a, b;
  always @(posedge clk) begin
    randsequence (p)
      p : { a = 1; } ;
    endsequence
    randsequence (q)
      q : { b = 2; } ;
    endsequence
  end
endmodule
