typedef struct packed { logic v; logic [7:0] strb; } req_t;
module dut(input req_t a [3], input logic [1:0] k, output logic signed [7:0] w);
  assign w = $signed(a[k].strb);
endmodule
