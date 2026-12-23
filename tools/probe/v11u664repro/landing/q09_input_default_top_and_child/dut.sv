module ch(input logic [3:0] a = 4'd2, output logic [3:0] q);
  assign q = a;
endmodule
module top(input logic [3:0] a = 4'd7, output logic [3:0] o, output logic [3:0] p);
  ch c0 (.a(a), .q(o));
  ch c1 (.q(p));
endmodule
