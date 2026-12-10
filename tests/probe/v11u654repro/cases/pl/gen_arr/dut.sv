module top;
  typedef enum {A0, A1, A2} k_t;
  if (1) begin : g
    k_t v[2] = '{A2, A1};
  end
endmodule
