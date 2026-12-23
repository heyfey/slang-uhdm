package up;
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
endpackage
package ep;
  parameter int N = 21;
  parameter int W = up::vb(N);
endpackage
module sub import ep::*; (input logic [W-1:0] a, output logic [W-1:0] o);
  assign o = a;
endmodule
module top (input logic [4:0] a, output logic [4:0] o0, o1);
  sub u0 (.a(a), .o(o0));
  sub u1 (.a(~a), .o(o1));
endmodule
