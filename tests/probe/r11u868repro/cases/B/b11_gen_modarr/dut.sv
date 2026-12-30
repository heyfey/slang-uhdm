// § modArrBoundBitsTypeFolds868
package pkg;
  typedef struct packed { logic a, b; } st_t;
endpackage
module sub(input wire i, output wire o);
  assign o = i;
endmodule
module top(input wire [1:0] i, output wire [1:0] o);
  if (1) begin : g
    sub u [$bits(pkg::st_t)-1:0] (.i(i), .o(o));
  end
endmodule
