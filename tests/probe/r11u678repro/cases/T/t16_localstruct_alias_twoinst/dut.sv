module m (input logic [7:0] a, output logic [7:0] y);
  typedef struct packed {
    logic [7:0] x;
  } struct_t;
  typedef struct_t a_t;
  a_t c;
  assign c = a;
  assign y = c;
endmodule
module dut (input logic [7:0] a, output logic [7:0] y, output logic [7:0] z);
  m u1 (.a(a), .y(y));
  m u2 (.a(a), .y(z));
endmodule
