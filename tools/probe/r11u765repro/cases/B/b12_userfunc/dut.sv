module child(output int a);
   parameter  int Depth = 999;
   function automatic int f(int v); return v + 1; endfunction
   localparam int Aw = f(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   child #(.Depth(N)) u (.a(o));
endmodule
