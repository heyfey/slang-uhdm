module top;
  parameter W = 4;
  logic [W-1:0] a;
  if (W > 2) begin : gi
    initial $my_t(a);
  end
endmodule
