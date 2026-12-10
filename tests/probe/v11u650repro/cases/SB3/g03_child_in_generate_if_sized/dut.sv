package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 4'h3, ST, JMP } op_t;
endpackage
module sub import opc::*; (output logic [7:0] w);
  logic [7:0] x [LD];
  assign w = x[0];
endmodule
module dut (output logic [7:0] w);
  if (1) begin : g
    sub u(.w(w));
  end
endmodule
