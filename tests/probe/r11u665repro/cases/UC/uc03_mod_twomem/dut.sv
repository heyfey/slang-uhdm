module dut (output logic [63:0] o);
  typedef union packed { logic [7:0] value; bit signed [7:0] other; } u_t;
  wire [7:0] a = 8'hAC;
  assign o = u_t'(a);
endmodule
