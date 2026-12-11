module top(input logic [3:0] a);
  initial begin
    d1: $display("%d", a);
  end
endmodule
