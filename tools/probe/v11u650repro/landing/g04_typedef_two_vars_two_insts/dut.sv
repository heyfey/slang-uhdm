package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST, JMP } op_t;
endpackage
module sub import opc::*; (output logic [7:0] w);
  typedef logic [7:0] arr_t [LD];
  arr_t a, b;
  assign w = a[0] ^ b[0];
endmodule
module dut (output logic [7:0] w, v);
  sub u1(.w(w));
  sub u2(.w(v));
endmodule
