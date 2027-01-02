module top(input a, output b);
  real iv = 0.5;
  if (1) begin : g
    buf #iv n (b, a);
  end
endmodule
