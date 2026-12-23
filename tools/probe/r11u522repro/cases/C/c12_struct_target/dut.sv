module top(output logic [7:0] o, output logic [7:0] p);
   typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
   typedef enum logic [1:0] {A, B, C} e_t;
   assign o = s_t'(8'h5a);
   assign p = e_t'(2);
endmodule
