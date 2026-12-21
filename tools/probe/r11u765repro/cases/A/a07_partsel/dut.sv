module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter logic [15:0] V = 16'h00a0;
   localparam int N = V[7:0];
   child #(.Depth(N)) u (.a(o));
endmodule
