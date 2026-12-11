interface ifc (input logic [7:0] a);
  typedef struct packed {
    logic [7:0] x;
  } struct_t;
  typedef struct_t a_t;
  a_t c;
  assign c = a;
endinterface
module dut (input logic [7:0] a, output logic [7:0] y);
  ifc u (a);
  assign y = u.c;
endmodule
