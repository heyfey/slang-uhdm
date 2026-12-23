package p;
  localparam logic [3:0] a = 4'h3;
  localparam logic [7:0] b = {a, 4'h1};
  typedef enum logic [b[3:0]+3:0] { e0, e1 } e_t;
endpackage
module top; endmodule
