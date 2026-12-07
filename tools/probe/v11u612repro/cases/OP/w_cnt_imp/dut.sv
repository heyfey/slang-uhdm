module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = $countones({A -> B, 1'b1});
  assign o = P;
endmodule
