module top(input a, output b);
  integer iv;
  if (1) begin : g
    buf #iv n (b, a);
  end
endmodule
