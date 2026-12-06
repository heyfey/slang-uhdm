module dut (output logic [7:0] o);
  struct { logic [7:0] a; bit [3:0] b; } s = '{1, 2};
  assign o = s.a;
endmodule
