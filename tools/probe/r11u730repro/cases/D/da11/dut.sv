package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:1] r_t;
  localparam r_t P = '{default: PARALLEL};
endpackage
module dut #(parameter bit G = 1) (output logic [3:0] o);
  import pack::*;
  if (G) begin : gi
    assign o = P;
  end
endmodule
