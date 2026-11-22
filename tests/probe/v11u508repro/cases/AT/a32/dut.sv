module top;
  localparam int a = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    localparam int b = a + i + 1;
    typedef enum logic [b-1:0] { e0, e1 } e_t;
    e_t x;
  end
endmodule
