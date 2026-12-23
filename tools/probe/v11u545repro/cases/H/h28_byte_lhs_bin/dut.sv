module top (output byte o);
  localparam logic [15:0] T [2] = '{16'h0, 16'b1010_0101_1111_0000};
  assign o = T[1];
endmodule
