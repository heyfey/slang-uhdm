typedef enum logic {A, B} e_t;
typedef struct packed { e_t f; } s_t;
interface i;
  s_t x = 1'b1;
endinterface
module t;
  i u();
endmodule
