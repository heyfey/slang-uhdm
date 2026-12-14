module dut (input logic i, output logic y);
  typedef struct packed { logic phase; } ph_t;
  localparam ph_t A [1] = '{'{phase: 1'b1}};
  assign y = A[0].phase ^ i;
endmodule
