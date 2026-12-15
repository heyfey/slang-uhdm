package pk;
  typedef struct packed { logic l; logic [1:0] m; } s_t;
  parameter s_t PR[2] = '{
    '{l: 1'b0, m: 2'd1},
    '{l: 1'b1, m: 2'd2}
  };
endpackage
`include "rd.sv"
module dut (output logic a);
  rd u (.o(a));
endmodule
