package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:1] r_t;
  typedef struct packed { r_t a; } s_t;
  localparam s_t P = '{a: '{default: PARALLEL}};
endpackage
module sub(output logic [3:0] o);
  import pack::*;
  assign o = P.a;
endmodule
module dut(output logic [11:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.o(o[i*4 +: 4]));
  end
endmodule
