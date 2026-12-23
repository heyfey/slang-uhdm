module ch(input logic a, output logic y);
  assign y = ~a;
endmodule
module top(input logic [7:0] a, input logic [3:0] b, output logic [3:0] o, output logic [3:0] p);
  ch c [3:0] (a[7:4], o[3:0]);
  ch d [3:0] (a[3:0] & b, p);
endmodule
