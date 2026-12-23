package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef struct packed { e_t a; e_t b; } s_t;
  localparam s_t P = '{PARALLEL, DISABLED};
endpackage
module dut #(parameter bit G = 1) (output logic [3:0] o);
  import pack::*;
  if (G) begin : gi
    assign o = P;
  end else begin : ge
    assign o = '0;
  end
endmodule
