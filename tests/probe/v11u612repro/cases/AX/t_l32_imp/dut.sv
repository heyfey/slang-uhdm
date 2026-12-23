module top(output int o);
  localparam logic [31:0] A = 5, B = 3;
  localparam logic [31:0] P = A -> B;
  assign o = P;
endmodule
