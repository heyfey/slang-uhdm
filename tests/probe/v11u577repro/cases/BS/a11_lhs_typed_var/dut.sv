// The LHS is a plain variable of a typedef type (writeCont_assign's tps arm).
typedef struct packed { logic v; logic [7:0] strb; } req_t;
typedef logic [7:0] b_t;
module dut(input req_t a [3], input logic [1:0] k, output b_t w);
  assign w = $unsigned(a[k].strb);
endmodule
