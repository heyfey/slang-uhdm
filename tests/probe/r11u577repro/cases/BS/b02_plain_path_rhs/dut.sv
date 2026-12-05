typedef struct packed { logic v; logic [7:0] strb; } req_t;
// The right-hand side is the path itself.
module dut(input req_t a [3], input logic [1:0] k, output logic [7:0] w);
  assign w = a[k].strb;
endmodule
