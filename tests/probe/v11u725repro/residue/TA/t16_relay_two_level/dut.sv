module leaf #(parameter type T = logic [7:0], parameter T X = 8'h5) (output logic o);
  assign o = ^X;
endmodule
module mid #(parameter type T = logic [7:0], parameter T X = 8'h6) (output logic o);
  leaf #(.X(X)) l (.o(o));
endmodule
module dut (output logic o);
  mid m (.o(o));
endmodule
