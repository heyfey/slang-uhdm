module t;
  typedef enum logic {A, B} e_t;
  typedef struct packed { e_t f; } s_t;
  if (1) begin : g
    s_t x = 1'b1;
  end
endmodule
