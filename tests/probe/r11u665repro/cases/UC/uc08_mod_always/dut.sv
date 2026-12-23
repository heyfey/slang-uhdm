module dut (output logic [63:0] o);
  typedef union packed { logic [7:0] value; } u_t;
  wire [7:0] a = 8'hAC;
  always_comb o = u_t'(a);
endmodule
