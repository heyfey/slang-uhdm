localparam int U = 5;
module top(output int o);
  localparam int B = 3;
  localparam int P = U -> B;
  assign o = P;
endmodule
