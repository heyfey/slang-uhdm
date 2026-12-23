module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (output logic [7:0] o);
  always_comb o = X;
endmodule
module dut (output logic [7:0] o);
  c u (.o(o));
endmodule
