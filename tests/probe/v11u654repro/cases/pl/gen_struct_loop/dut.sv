module top;
  typedef enum {A0, A1, A2} k_t;
  for (genvar i = 0; i < 2; i++) begin : g
    k_t v[2] = '{A2, A1};
  end
endmodule
