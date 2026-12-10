module dut (output logic [7:0] w);
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
  logic [7:0] x [ST];
  sub u (.w(w));
  assign x[0] = 0;
endmodule
module sub (output logic [7:0] w);
  assign w = 0;
endmodule
