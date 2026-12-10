package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST } op_t;
endpackage
module sub import opc::*; (output logic [7:0] o);
  logic [7:0] x [LD];
  assign o = 8'h0;
endmodule
module mid import opc::*; (output logic [7:0] o);
  sub u (.o(o));
endmodule
module dut (output logic [7:0] w);
  mid m (.o(w));
endmodule
