module top;
  localparam logic [7:0] A = 'h3;
  localparam B = A;
  localparam P = B << 4;
endmodule
