module top;
  localparam int a = 7;
  if (1) begin : g
    localparam int b = a + 1;
    typedef enum logic [b-1:0] { e0, e1 } e_t;
    e_t x;
  end
endmodule
