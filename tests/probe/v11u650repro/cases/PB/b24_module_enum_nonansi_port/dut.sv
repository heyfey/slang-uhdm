module dut (rf, w);
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
  input logic [7:0] rf [ST];
  output logic [7:0] w;
  assign w = rf[0];
endmodule
