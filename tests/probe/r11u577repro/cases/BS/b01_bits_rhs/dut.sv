typedef struct packed { logic v; logic [7:0] strb; } req_t;
// An elaborated continuous assignment whose right-hand side is a system call
// (not an operation): the reference index of the path's base select.
module dut(input req_t a [3], input logic [1:0] k, output int w);
  assign w = $bits(a[k].strb);
endmodule
