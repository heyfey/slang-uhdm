module dut (output logic [63:0] o);
  typedef union packed { int value; int unsigned other; } u_t;
  wire [31:0] a = 32'hAC;
  assign o = u_t'(a);
endmodule
