typedef struct packed { logic v; logic [7:0] strb; } req_t;
module dut(input req_t a [3], input logic [1:0] k, output int w);
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
  assign w = $bits(a[k]);
endmodule
