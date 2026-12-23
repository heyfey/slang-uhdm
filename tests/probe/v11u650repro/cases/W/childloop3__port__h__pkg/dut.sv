package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST } op_t;
endpackage
module sub import opc::*; (input logic [7:0] x [LD], output logic [7:0] o);
  assign o = x[0];
endmodule
module dut import opc::*; (output logic [7:0] w);
  logic [7:0] a [LD];
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.x(a), .o());
  end
  assign w = 8'h0;
endmodule
