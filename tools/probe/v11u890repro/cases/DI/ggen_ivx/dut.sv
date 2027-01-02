module top(input a, output b);
  integer iv = 1 + 1;
  if (1) begin : g
    buf #iv n (b, a);
  end
endmodule
