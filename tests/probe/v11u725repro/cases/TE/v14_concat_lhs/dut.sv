module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (input logic [8:0] i, output logic o);
  T v;
  logic b;
  assign {b, v} = i;
  assign o = ^X ^ ^v ^ b;
endmodule
module dut (input logic [8:0] i, output logic o);
  c u (.i(i), .o(o));
endmodule
