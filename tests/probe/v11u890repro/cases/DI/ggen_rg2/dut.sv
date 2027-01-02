module top(input a, output b);
  reg [3:0] iv = 2;
  if (1) begin : g
    buf #iv n (b, a);
  end
endmodule
