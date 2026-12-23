module ch(input logic [3:0] a, output logic [3:0] y);
  assign y = ~a;
endmodule
module top(input logic [7:0] a, output logic [7:0] o);
  ch c [1:0] (a[7:0], o[7:0]);
endmodule
