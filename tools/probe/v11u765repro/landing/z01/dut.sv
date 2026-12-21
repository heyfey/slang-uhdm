module child #(parameter int Depth = 999, parameter int Width = 8) (output int a, output int b);
   localparam int Aw = $clog2(Depth);
   localparam int Bw = $clog2(Depth);
   localparam int Ww = $clog2(Width);
   logic [$clog2(Depth)-1:0] addr;
   assign a = Aw + Bw;
   assign b = Ww;
endmodule
module top(output int o1, output int o2, output int o3, output int o4);
   typedef struct packed { int x; int y; } info_t;
   parameter info_t Info = info_t'(74);
   localparam int NumA = Info.x;
   localparam int NumB = Info.y;
   child #(.Depth(NumA), .Width(NumB)) u0 (.a(o1), .b(o2));
   child #(.Depth(NumB)) u1 (.a(o3), .b(o4));
endmodule
