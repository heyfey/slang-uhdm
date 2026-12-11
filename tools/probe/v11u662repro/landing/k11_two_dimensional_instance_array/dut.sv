module ch(input logic a, output logic y);
  assign y = ~a;
endmodule
module top(input logic [3:0] a, output logic [3:0] o);
  ch c [1:0][1:0] (.a(a), .y(o));
endmodule
