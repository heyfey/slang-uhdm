typedef enum logic {A, B} e_t;
typedef struct packed { e_t f; } s_t;
module t(output s_t x = 1'b1);
endmodule
