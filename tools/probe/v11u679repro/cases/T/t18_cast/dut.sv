module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef T [1:0] t2_t;
  logic [15:0] s;
  assign s = t2_t'(16'h1);
endmodule
