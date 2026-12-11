module m (output logic [63:0] o);
  typedef union packed { logic [7:0] value; } u_t;
  wire [7:0] a = 8'hAC;
  assign o = u_t'(a);
endmodule
module dut (output logic [63:0] o1, o2);
  m u1 (.o(o1));
  m u2 (.o(o2));
endmodule
