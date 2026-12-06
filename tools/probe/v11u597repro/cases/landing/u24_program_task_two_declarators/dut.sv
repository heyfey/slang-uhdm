program pr(input logic c, input int a);
  int r;
  task automatic run(input logic c, input int a);
    if (c) begin
      const int k = 4;
      int x = 1, y = 2;
      r = a + k + x + y;
    end
  endtask
  initial run(c, a);
endprogram
module top(input logic c, input int a);
  pr p(c, a);
endmodule
