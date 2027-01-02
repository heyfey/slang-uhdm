module child();
  wire [3:0] q;
  assign q = 1;
endmodule
module top();
  child inst();
endmodule
