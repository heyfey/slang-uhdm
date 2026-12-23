module m #(parameter A = 4);
  localparam B = A << 1;
endmodule
module top;
  m #(.A(8'd5)) u();
endmodule
