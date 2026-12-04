// procedural write of a $unit bit
bit failed = 1'b0;
module test;
  initial begin failed = 1'b1; $display(failed); end
endmodule
