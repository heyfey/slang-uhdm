module dut (input logic [15:0] a, output logic [63:0] o);
  typedef struct packed { logic [15:0] h; } e_t;
  e_t [1:0][1:0] v;
  assign v = {a, a, a, a};
  assign o = v;
endmodule
