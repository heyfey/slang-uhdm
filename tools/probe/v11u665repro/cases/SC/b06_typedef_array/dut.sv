module dut (output logic o);
  typedef logic [7:0] arr_t [4];
  arr_t a;
  logic d [$high(a):0];
  assign o = d[0];
endmodule
