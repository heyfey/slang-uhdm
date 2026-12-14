module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic [2:0] o);
  c #(.X(8'h9)) u0 (.o(o[0]));
  c #(.X(8'h9)) u1 (.o(o[1]));
  c u2 (.o(o[2]));
endmodule
