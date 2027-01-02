module top(input a, output b);
  parameter P = 3;
  integer iv = P;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    buf #iv n (bb[k], a);
  end
endmodule
