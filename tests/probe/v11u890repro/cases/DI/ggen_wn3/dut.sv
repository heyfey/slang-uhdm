module top(input a, output b);
  wire [3:0] iv = 3;
  if (1) begin : g
    buf #iv n (b, a);
  end
endmodule
