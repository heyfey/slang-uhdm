module dut (input logic [1:0] a, output logic [7:0] o);
  typedef enum logic [1:0] {A, B, C, D} e_t;
  e_t [1:0][1:0] v;
  assign v = {a, a, a, a};
  assign o = v;
endmodule
