typedef struct packed { logic v; logic [7:0] strb; } req_t;
// The right-hand side is a function call.
module dut(input req_t a [3], input logic [1:0] k, output logic [7:0] w);
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
  assign w = f(a[k].strb);
endmodule
