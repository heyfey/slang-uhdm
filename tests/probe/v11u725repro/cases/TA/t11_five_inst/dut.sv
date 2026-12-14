module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic [4:0] o);
  c u0 (.o(o[0]));
  c u1 (.o(o[1]));
  c u2 (.o(o[2]));
  c u3 (.o(o[3]));
  c u4 (.o(o[4]));
endmodule
