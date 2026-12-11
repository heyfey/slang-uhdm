module dut (input logic [7:0] a, output logic [7:0] y);
  typedef struct packed {
    logic [7:0] x;
  } struct_t;
  typedef struct_t a_t;
  a_t c;
  always_comb c.x = a;
  assign y = c;
endmodule
