module dut (output logic [63:0] o1, o2);
  typedef union packed signed { logic [7:0] value; } s_t;
  typedef union packed unsigned { logic signed [7:0] value; } u_t;
  wire [7:0] a = 8'hAC;
  assign o1 = s_t'(a);
  assign o2 = u_t'(a);
endmodule
