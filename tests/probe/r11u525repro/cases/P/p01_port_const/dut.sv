package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
endpackage
module dut(input p::t [1:0] a, output logic [9:0] y);
  assign y = a;
endmodule
