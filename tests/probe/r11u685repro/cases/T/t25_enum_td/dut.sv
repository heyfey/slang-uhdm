interface bif;
  typedef enum logic [1:0] {A, B} a_t;
  a_t a;
  assign a = B;
endinterface
module dut (output logic [1:0] q);
  bif i();
  assign q = i.a;
endmodule
