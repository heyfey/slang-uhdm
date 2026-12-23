package pack;
  typedef enum logic [3:0] { DISABLED = 4'h3, PARALLEL = 4'b0101 } e_t;
  typedef struct packed { e_t a; e_t b; } s_t;
  localparam s_t P = '{PARALLEL, DISABLED};
endpackage
module dut(output logic [7:0] o);
  import pack::*;
  assign o = P;
endmodule
