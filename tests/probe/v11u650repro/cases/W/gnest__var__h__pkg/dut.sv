package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 2; j++) begin : h
      logic [7:0] x [LD];
    end
  end
  assign w = 8'h0;
endmodule
