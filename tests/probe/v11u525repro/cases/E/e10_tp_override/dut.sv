module child #(parameter type T = logic [3:0]) (input logic [15:0] a, output logic [15:0] y);
  typedef T [1:0] p_t;
  typedef p_t [1:0] e_t;
  e_t x;
  assign x = a;
  assign y = x;
endmodule
module dut(input logic [15:0] a, output logic [15:0] y, output logic [15:0] z);
  child #(.T(logic [3:0])) c0(.a(a), .y(y));
  child #(.T(logic [1:0])) c1(.a(a), .y(z));
endmodule
