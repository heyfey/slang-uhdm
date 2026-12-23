module dut (output logic [63:0] o);
  typedef union packed { logic [7:0] value; } u_t;
  assign o = u_t'('hAC);
endmodule
