module child #(parameter int Depth = 999) (output int a);
   logic [$clog2(Depth)-1:0] addr;
   assign a = addr;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
