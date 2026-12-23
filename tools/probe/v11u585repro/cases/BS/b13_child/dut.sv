typedef struct packed { logic v; logic [7:0] strb; } req_t;
module c(input req_t a [3], input logic [1:0] k, output logic w);
  assign w = $isunknown(a[k].strb);
endmodule
module top(input req_t a [3], input logic [1:0] k, output logic w);
  c u(.a(a), .k(k), .w(w));
endmodule
