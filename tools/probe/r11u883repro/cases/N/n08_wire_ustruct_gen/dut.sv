module t;
  typedef struct {
    logic [7:0] a;
    logic b;
  } u_t;
  for (genvar i = 0; i < 2; i++) begin : g
    wire u_t w;
  end
endmodule
