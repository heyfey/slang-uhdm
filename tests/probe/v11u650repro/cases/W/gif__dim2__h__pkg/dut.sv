package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  if (1) begin : g
      logic [7:0] x [LD][LD];
  end
  assign w = 8'h0;
endmodule
