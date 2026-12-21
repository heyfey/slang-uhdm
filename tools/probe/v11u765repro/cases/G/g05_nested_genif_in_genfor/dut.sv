module child(output int a);
   parameter  int Depth = 999;
   localparam int Aw = $clog2(Depth);
   assign a = Aw;
endmodule
module top(output int o[2]);
   typedef struct packed { int x; } info_t;
   parameter info_t Info = info_t'(10);
   localparam int N = Info.x;
   for (genvar i = 0; i < 2; i++) begin : g
     if (i == 1) begin : h
       child #(.Depth(N)) u (.a(o[i]));
     end else begin : e
       assign o[i] = 0;
     end
   end
endmodule
