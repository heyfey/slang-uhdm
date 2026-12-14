module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (output logic [7:0] o);
  assign o = X;
endmodule
module dut (output logic [7:0] o, p);
  c u0 (.o(o));
  c u1 (.o(p));
endmodule
