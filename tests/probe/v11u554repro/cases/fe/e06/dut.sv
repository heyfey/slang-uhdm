// a module-level packed enum array only (no function)
module dut #(parameter int N = 4) (input logic [N-1:0][1:0] a, output logic [N-1:0][1:0] o);
  typedef enum logic [1:0] { E0, E1 } e_t;
  e_t [N-1:0] v;
  assign v = a;
  assign o = v;
endmodule
