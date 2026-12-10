module dut (output logic [7:0] w);
  typedef enum int { NOP = 0, LD, ST, JMP } op_t;
  logic [7:0] x [ST];
  assign w = x[0];
endmodule
