module top;
  localparam P = 4'd1 << 2;
  logic [7:0] x;
  assign x = P'(3);
endmodule
