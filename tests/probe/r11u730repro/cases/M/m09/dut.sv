package pack;
  typedef enum logic [1:0] { A, B } e_t;
  typedef e_t [0:4][0:1] f_t;
endpackage
module sub(input pack::f_t i, output logic [19:0] o);
  assign o = i;
endmodule
module dut(input pack::f_t i, output logic [19:0] o1, o2);
  sub u1(.i(i), .o(o1));
  sub u2(.i(i), .o(o2));
endmodule
