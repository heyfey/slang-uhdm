module sub(input logic [3:0] i, output logic o);
  assign o = ^i;
endmodule
module dut(input logic [15:0] v, output logic y);
  localparam int W [2] = '{4, 8};
  sub u(.i(v[W[0]-1:0]), .o(y));
endmodule
