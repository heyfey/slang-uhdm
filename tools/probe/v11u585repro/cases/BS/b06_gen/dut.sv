typedef struct packed { logic v; logic [7:0] strb; } req_t;
module top(input req_t a [3], input logic [1:0] k, input logic [2:0] j, output logic [3:0] w);
  function automatic logic g(logic [7:0] x); return ^x; endfunction
  if (1) begin : gg assign w = $isunknown(a[k].strb); end
endmodule
