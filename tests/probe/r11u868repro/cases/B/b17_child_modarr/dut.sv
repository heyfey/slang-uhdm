// § modArrBoundBitsTypeFolds868
package pkg;
  typedef struct packed { logic a, b; } st_t;
endpackage
module sub(input wire i, output wire o);
  assign o = i;
endmodule
module mid(input wire [1:0] i, output wire [1:0] o);
  sub u [$bits(pkg::st_t)-1:0] (.i(i), .o(o));
endmodule
module top(input wire [1:0] i, output wire [1:0] o);
  mid m(.i(i), .o(o));
endmodule
