module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (input logic [9:0] i, output logic o);
  assign o = ^(T'(i) ^ X);
endmodule
module dut (input logic [9:0] i, output logic o);
  c u (.i(i), .o(o));
endmodule
