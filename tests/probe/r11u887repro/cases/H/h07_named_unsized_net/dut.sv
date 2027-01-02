module m();
  parameter s = 4;
  parameter l = 1;
  wire [s-1:l] d;
endmodule

module top();
  m #(.l(0)) u();
endmodule
