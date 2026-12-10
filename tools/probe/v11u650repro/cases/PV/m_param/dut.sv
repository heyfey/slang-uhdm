package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; #(parameter logic [7:0] rf [ST] = '{8'd1, 8'd2}) (output logic [7:0] w);
  assign w = rf[0];
endmodule
