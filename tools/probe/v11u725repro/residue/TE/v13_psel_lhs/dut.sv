module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (input logic [7:0] i, output logic o);
  T v;
  assign v[3:0] = i[3:0];
  assign v[7:4] = i[7:4];
  assign o = ^X ^ ^v;
endmodule
module dut (input logic [7:0] i, output logic o);
  c u (.i(i), .o(o));
endmodule
