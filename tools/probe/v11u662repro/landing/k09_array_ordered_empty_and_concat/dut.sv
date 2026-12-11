module ch(input logic a, output logic y);
  assign y = ~a;
endmodule
module top(input logic [1:0] a, input logic b, output logic [1:0] o);
  ch c [1:0] (a, );
  ch d [1:0] ({b, a[0]}, o);
  ch e [1:0] (.a(a), .y());
endmodule
