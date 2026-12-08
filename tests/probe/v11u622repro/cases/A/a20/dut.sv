module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [3:0] a);
  typedef enum int {X0, X1, X2} e_t;
  localparam e_t WB = X2;
  localparam int BB = 2;
  ff2 #(.W(BB)) u (.d(a[WB +: BB]));
endmodule
