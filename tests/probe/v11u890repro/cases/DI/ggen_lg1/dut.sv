module top(input a, output b);
  logic [3:0] iv = 4'd1;
  if (1) begin : g
    buf #iv n (b, a);
  end
endmodule
