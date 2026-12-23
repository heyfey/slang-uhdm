module c #(parameter type T = logic signed [7:0], parameter T X = -8'sd3) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o);
  c u (.o(o));
endmodule
