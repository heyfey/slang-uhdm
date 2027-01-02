module t;
  typedef enum logic {A, B} e_t;
  typedef struct packed { e_t f; } s_t;
  for (genvar i = 0; i < 3; i++) begin : g
    s_t x = 1'b1;
  end
endmodule
