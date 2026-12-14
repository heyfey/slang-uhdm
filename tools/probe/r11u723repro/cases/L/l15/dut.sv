package p;
  typedef struct packed { logic a; logic [2:0] b; } info_t;
endpackage
module sub import p::*; #(parameter info_t [1:0] Info = '{ '{a:1'b1, b:3'd2}, '{a:1'b0, b:3'd5} }) (input logic [1:0] d, output logic x);
  assign x = Info[d[0]].a;
endmodule
module dut (input logic [1:0] d, output logic x, output logic y);
  sub s1 (.d(d), .x(x));
  sub #(.Info('{ '{a:1'b0, b:3'd1}, '{a:1'b1, b:3'd4} })) s2 (.d(d), .x(y));
endmodule
