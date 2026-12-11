package p;
  typedef union packed { logic [7:0] value; } u_t;
endpackage
module dut (output logic [63:0] o);
  wire [7:0] a = 8'hAC;
  assign o = p::u_t'(a);
endmodule
