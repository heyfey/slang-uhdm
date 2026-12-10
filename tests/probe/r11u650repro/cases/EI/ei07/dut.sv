package p;
  typedef enum logic [1:0] { A, B, C } e_t;
endpackage
module dut (output logic [1:0] o);
  typedef union packed { logic [1:0] x; p::e_t m; } u_t;
  localparam u_t D = 2'b01;
  assign o = D;
endmodule
