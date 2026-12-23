// A system call RHS holding an unsized literal (writeCont_assign clones the
// assignment when it detects an unsized constant, UhdmWriter.cpp).
typedef struct packed { logic v; logic [7:0] strb; } req_t;
module dut(input req_t a [3], input logic [1:0] k, output logic [8:0] w);
  assign w = $signed(a[k].strb + 1);
endmodule
