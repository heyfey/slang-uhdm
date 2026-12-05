typedef struct packed { logic v; logic [7:0] strb; } req_t;
// b02 in an instantiated module.
module sub(input req_t a [3], input logic [1:0] k, output logic [7:0] w);
  assign w = a[k].strb;
endmodule
module dut(input req_t a [3], input logic [1:0] k, output logic [7:0] w);
  sub u (.a(a), .k(k), .w(w));
endmodule
