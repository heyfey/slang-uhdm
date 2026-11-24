package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
endpackage
module dut #(parameter int N = 2) (input p::t [N-1:0] a, output logic [9:0] y);
  assign y = a;
endmodule
