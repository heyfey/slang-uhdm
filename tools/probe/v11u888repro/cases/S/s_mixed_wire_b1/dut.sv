module t;
  typedef enum logic {A, B} e_t;
  typedef struct packed { logic g; e_t f; } s_t;
  wire s_t x = 1'b1;
endmodule
