package p;
  localparam int a = 6;
  localparam logic signed [15:0] b = -a + 16'sd12;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
