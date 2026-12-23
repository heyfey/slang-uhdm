module ch(input logic a, output logic y);
  assign y = ~a;
endmodule
module top #(parameter int N = 3)(input logic [2:0] a, output logic [2:0] o, output logic [1:0] p);
  ch c [N-1:0] (a[N-1:0], o);
  ch d [0:1] (a[1:0], p);
endmodule
