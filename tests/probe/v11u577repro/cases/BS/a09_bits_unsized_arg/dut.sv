// $bits of an expression with an unsized literal.
typedef struct packed { logic v; logic [7:0] strb; } req_t;
module dut(input req_t a [3], input logic [1:0] k, output int w);
  assign w = $countones(a[k+1].strb);
endmodule
