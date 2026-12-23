module dut (input logic [7:0] x, output logic [7:0] o);
  typedef enum logic { L0, L1 } e_t;
  e_t [1:0][1:0][1:0] v [2][1];
  assign v[0][0] = x;
  assign v[1][0] = ~x;
  assign o = v[0][0] ^ v[1][0];
endmodule
