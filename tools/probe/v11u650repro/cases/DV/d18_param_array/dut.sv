package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  localparam logic [7:0] T [ST] = '{8'd1, 8'd2};
  assign w = T[0];
endmodule
