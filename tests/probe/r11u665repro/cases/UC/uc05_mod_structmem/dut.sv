module dut (output logic [63:0] o);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } s_t;
  typedef union packed { s_t s; logic [7:0] value; } u_t;
  wire [7:0] a = 8'hAC;
  assign o = u_t'(a);
endmodule
