module ch(input logic a, output logic y);
  assign y = ~a;
endmodule
module top(input logic [1:0] a, output logic [1:0] o, output logic [1:0] p);
  ch c [1:0] (.a(a), .y(o));
  ch d [1:0] (a, p);
endmodule
