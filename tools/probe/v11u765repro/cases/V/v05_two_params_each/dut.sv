module child #(parameter int A = 9, parameter int B = 9) (output int a);
   localparam int Ca = $clog2(A);
   localparam int Cb = $clog2(B);
   assign a = Ca + Cb;
endmodule
module top(output int o);
   typedef struct packed { int x; int y; } info_t;
   parameter info_t Info = info_t'(64'h0000000a_00000014);
   localparam int NA = Info.x;
   localparam int NB = Info.y;
   child #(.A(NA), .B(NB)) u (.a(o));
endmodule
