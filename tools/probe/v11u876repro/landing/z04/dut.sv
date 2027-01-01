// landing 876 z04: carriage returns that end no line
module top (input a, input b, output c, output d, output e);
  assign c = a & b;  assign d = a | b;
  assign e = a ^ b;
endmodule
