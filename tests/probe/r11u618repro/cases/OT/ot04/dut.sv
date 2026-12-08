module top(output real o);
  parameter p = 1.0/0.0;
  assign o = p;
endmodule
