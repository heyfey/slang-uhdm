// rank 29: two unpacked dimensions.
module dut (input logic [5:0] x, output logic [5:0] o);
  typedef enum logic [2:0] { A = 3'b011, B = 3'b100 } e_t;
  e_t [1:0] v [2][2];
  assign v[0][0] = x;
  assign o = v[0][0];
endmodule
