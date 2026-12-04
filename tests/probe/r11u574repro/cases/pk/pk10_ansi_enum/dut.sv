package p;
  typedef enum logic [1:0] {A, B} e_t;
endpackage
module dut import p::*; (input e_t [1:0][2:1] a, output logic o);
  assign o = a[0][1] == A;
endmodule
