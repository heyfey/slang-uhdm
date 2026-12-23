package q;
  localparam int x = 4;
endpackage
package p;
  localparam int b = q::x + 1;
  typedef enum bit [b-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
