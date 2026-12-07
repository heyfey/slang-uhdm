package p;
  logic [2:0] q;
  function automatic void f;
    input int a;
    logic [2:0] e;
    e[0] = a[0];
    q = e;
  endfunction
endpackage
module dut(input logic [7:0] d, output logic [2:0] o);
  import p::*;
  initial begin f(d); o = q; end
endmodule
