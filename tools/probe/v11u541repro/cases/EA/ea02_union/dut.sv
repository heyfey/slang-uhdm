module dut (input logic [7:0] x, output logic [7:0] o);
  typedef union packed { logic [1:0] a; logic [1:0] b; } u_t;
  u_t [1:0] v [2];
  assign v[0] = x[3:0];
  assign v[1] = x[7:4];
  assign o = {v[1], v[0]};
endmodule
