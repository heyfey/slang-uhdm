package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h6, ST, JMP } op_t;
endpackage
module child import opc::*; (output logic [7:0] w);
  logic [7:0] x [LD];
  assign w = x[0];
endmodule
module dut (output logic [7:0] w, output logic [7:0] w2);
  child u (.w(w));
  child u2 (.w(w2));
endmodule
