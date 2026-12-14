package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef struct packed { e_t a; e_t b; } s_t;
  localparam s_t P = '{PARALLEL, DISABLED};
endpackage
module sub(output logic [3:0] o);
  import pack::*;
  assign o = P;
endmodule
module dut(output logic [11:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.o(o[i*4 +: 4]));
  end
endmodule
