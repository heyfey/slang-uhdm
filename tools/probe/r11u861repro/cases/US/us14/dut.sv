module top;
  logic [7:0] a;
  for (genvar i = 0; i < 3; i++) begin : g
    initial $my_t(i, a, 2'b01);
  end
endmodule
