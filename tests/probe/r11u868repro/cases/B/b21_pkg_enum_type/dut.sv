// § modArrBoundBitsTypeFolds868
package pkg;
  typedef enum logic [1:0] { A, B } e_t;
endpackage
module sub(input wire i, output wire o);
  assign o = i;
endmodule
module top(input wire [1:0] i, output wire [1:0] o);
  sub u [$bits(pkg::e_t)-1:0] (.i(i), .o(o));
endmodule
