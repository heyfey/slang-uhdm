module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef struct packed {logic [1:0] a; logic [1:0] b;} s_t;
  typedef s_t [1:0][1:0] s22_t;
  s22_t s;
endmodule
