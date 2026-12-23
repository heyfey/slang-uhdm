package p;
  localparam logic [7:0] a = 8'd5;
  localparam logic [7:0] b = a + 8'd3;
  typedef enum logic [b-1:0] { e0, e1, e2 } e_t;
endpackage
module top; endmodule
