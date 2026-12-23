module top;
typedef struct packed { logic [7:0] lo; logic [7:0] hi; } r_t;
int m[r_t];
int s;
initial foreach (m[r]) s = s + r.lo;
endmodule
