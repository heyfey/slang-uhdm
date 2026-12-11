package p;
  localparam S = 2;
  typedef enum logic [3:0] { C = S, D } e_t;
endpackage
module dut (output logic [3:0] o);
  assign o = p::C;
endmodule
