module m(d);
  parameter s = 4;
  parameter l = 1;
  input [s-1:l] d;
endmodule

module top();
  m #(.l(1'b0)) u();
endmodule
