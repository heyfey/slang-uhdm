package pkg;
  typedef struct packed {
    logic [7:0] x;
  } struct_t;
  typedef struct_t a_t;
endpackage
module dut (input logic [7:0] a, output logic [7:0] y);
  pkg::a_t c;
  assign c = a;
  assign y = c;
endmodule
