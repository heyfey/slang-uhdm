typedef struct packed { logic v; logic [7:0] strb; } req_t;
module top(input req_t [2:0] a, input logic [1:0] k, output logic w);
  assign w = $isunknown(a[k].strb);
endmodule
