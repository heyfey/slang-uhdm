module top;
  for (genvar i = 0; i < 3; i++) begin : g
    struct {
      logic x;
      logic z;
    } k [1:0];
  end
endmodule
