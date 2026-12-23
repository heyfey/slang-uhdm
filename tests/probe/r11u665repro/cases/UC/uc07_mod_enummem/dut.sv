module dut (output logic [63:0] o);
  typedef enum logic [7:0] { A = 8'd1, B = 8'd2 } e_t;
  typedef union packed { e_t e; logic [7:0] value; } u_t;
  wire [7:0] a = 8'hAC;
  assign o = u_t'(a);
endmodule
