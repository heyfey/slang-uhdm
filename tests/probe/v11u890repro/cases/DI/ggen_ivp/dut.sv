module top(input a, output b);
  parameter P = 3;
  integer iv = P;
  if (1) begin : g
    buf #iv n (b, a);
  end
endmodule
