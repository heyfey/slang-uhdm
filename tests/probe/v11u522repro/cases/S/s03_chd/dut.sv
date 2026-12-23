package pk; typedef struct packed { logic [3:0] a; logic [3:0] b; } ps_t; endpackage
module sub(output logic [7:0] a);
   typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t; typedef union packed { logic [7:0] w; logic [1:0][3:0] h; } u_t; typedef enum logic [1:0] {A, B, C} e_t;
   localparam int P = 6; localparam s_t SP = 8'h12;
   assign a = pk::ps_t'(8'h5a);
endmodule
module top(output logic [7:0] a);
   sub u(.*);
endmodule
