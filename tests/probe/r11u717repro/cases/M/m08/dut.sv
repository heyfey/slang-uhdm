package mp;
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
endpackage
import mp::iw;
module sub (input logic [31:0] r, output logic [31:0] o);
  if (1) begin : a
    assign o = r;
  end
endmodule
module top (input logic [31:0] r, output logic [31:0] o0, o1, o2);
  sub u0 (.r(r), .o(o0));
  sub u1 (.r(r), .o(o1));
  sub u2 (.r(r), .o(o2));
endmodule
