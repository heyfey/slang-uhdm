module dut(i, o);
  parameter type T = logic [7:0];
  typedef T [1:0] t2_t;
  input t2_t i;
  output logic o;
endmodule
