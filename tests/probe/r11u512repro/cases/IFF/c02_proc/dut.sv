module top;
  bit a, b, c;
  initial begin
    c = (a <-> b);
    if (a <-> c) c = 1'b0;
  end
endmodule
