module dut (input logic i, output logic y);
  typedef struct packed { logic phase; } ph_t;
  localparam ph_t A [2] = '{'{phase: 1'b1}, '{phase: 1'b0}};
  assign y = A[i].phase;
endmodule
