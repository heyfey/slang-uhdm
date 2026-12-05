package pk;
  typedef union packed { logic [15:0] F; logic [15:0] G; } u_t;
endpackage
module dut import pk::*; #(parameter u_t P = 16'hA5C3) (output logic [3:0] o);
  assign o = P.G[11:8];
endmodule
