module dut (output logic [7:0] w);
  typedef enum logic [7:0] { NOP = 1, LD = 'h5, ST, JMP } op_t;
  logic [7:0] x [ST];
  assign w = x[0];
endmodule
