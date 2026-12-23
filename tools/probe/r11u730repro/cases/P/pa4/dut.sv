package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef struct packed { e_t a; e_t b; } s_t;
  localparam s_t P = '{PARALLEL, DISABLED};
endpackage
module sub(output logic [3:0] o);
  import pack::*;
  assign o = P.a;
endmodule
module dut(output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    sub u(.o(o[i*4 +: 4]));
  end
endmodule
