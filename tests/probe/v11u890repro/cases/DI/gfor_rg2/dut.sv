module top(input a, output b);
  reg [3:0] iv = 2;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    buf #iv n (bb[k], a);
  end
endmodule
