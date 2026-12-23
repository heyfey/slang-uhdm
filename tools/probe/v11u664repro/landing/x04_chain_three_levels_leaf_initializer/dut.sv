module leaf(input logic a, output logic [7:0] q = 'hA, output logic r = 1'b1);
endmodule
module mid(input logic a, output logic [7:0] q, output logic r = 1'b0);
  leaf u (.a(a), .q(q));
endmodule
module top(input logic a, output logic [7:0] o, output logic [7:0] p, output logic t = 1'b1);
  mid m0 (.a(a), .q(o));
  mid m1 (.a(~a), .q(p));
endmodule
