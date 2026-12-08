module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
typedef struct packed { logic [3:0] f; logic [3:0] g; } s_t;
module dut (input s_t s);
  localparam int WB = 2;
  localparam int BB = 2;
  ff2 #(.W(BB)) u (.d(s.f[WB +: BB]));
endmodule
