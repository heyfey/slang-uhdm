interface ifc;
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   int a;
   assign a = Aw;
endinterface
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   ifc #(.Depth(N)) i ();
   assign o = i.a;
endmodule
