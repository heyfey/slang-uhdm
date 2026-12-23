module ch(input logic a, output logic [3:0] q = 4'h5);
endmodule
module top(input logic a);
  ch c0 (.a(a), .q());
  ch c1 (.a(a));
  ch c2 (a, );
endmodule
