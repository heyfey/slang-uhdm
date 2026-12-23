module top;
typedef enum {A, B, C} e_t;
int m[e_t];
int s;
initial foreach (m[k]) s = s + m[k] + k;
endmodule
