module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   localparam int Sel = 1;
   case (Sel)
     1: begin : g
       child #(.Depth(N)) u (.a(o));
     end
     default: begin : h
       assign o = 0;
     end
   endcase
endmodule
