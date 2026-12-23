typedef struct packed { logic v; logic [7:0] strb; } req_t;
// Control: the right-hand side is an operation (writeCont_assign clones it).
module dut(input req_t a [3], input logic [1:0] k, output logic [7:0] w);
  assign w = ~a[k].strb;
endmodule
