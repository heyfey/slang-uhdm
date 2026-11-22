package q;
  localparam int x = 4;
  localparam int y = x + 1;
endpackage
package p;
  localparam int b = q::y * 2;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
