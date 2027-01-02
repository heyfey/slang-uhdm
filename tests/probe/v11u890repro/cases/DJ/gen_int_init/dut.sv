module top(input a, output b);
  if (1) begin : g
    integer iv = 2;
    buf #iv n (b, a);
  end
endmodule
