typedef struct packed { logic v; logic [7:0] strb; } req_t;
module dut(input req_t a [3], input logic [1:0] k, output int w);
  assign #1 w = $countones(a[k].strb);
endmodule
