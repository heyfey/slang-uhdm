package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef struct packed { e_t a; e_t b; } s_t;
  localparam s_t P = '{PARALLEL, DISABLED};
endpackage
module sub(output logic [3:0] o);
  import pack::*;
  assign o = P;
endmodule
module dut(output logic [3:0] o1, o2, o3);
  sub u1(.o(o1));
  sub u2(.o(o2));
  sub u3(.o(o3));
endmodule
