package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
endpackage
module dut #(parameter int N = 1) (input p::t [N-1:0] a, output logic v, output logic [3:0] d);
  assign v = a[0].b;
  assign d = a[0].a;
endmodule
