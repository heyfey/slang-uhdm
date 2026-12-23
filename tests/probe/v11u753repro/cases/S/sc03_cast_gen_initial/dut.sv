module top;
  for (genvar i = 0; i < 3; i++) begin : g
    int r;
    initial begin
      typedef logic [7:0] b_t;
      r = b_t'(i + 256);
    end
  end
endmodule
