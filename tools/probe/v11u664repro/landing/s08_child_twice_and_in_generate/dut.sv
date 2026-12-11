module ch(input logic a, output logic [31:0] q);
  function automatic int f(input signed b, input unsigned c);
    return b + c;
  endfunction
  assign q = f(a, a);
endmodule
module top(input logic [2:0] a, output logic [31:0] o [3]);
  if (1) begin : g
    ch c (.a(a[0]), .q(o[0]));
  end
  ch c1 (.a(a[1]), .q(o[1]));
  ch c2 (.a(a[2]), .q(o[2]));
endmodule
