module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (input T i, output logic [7:0] o);
  assign o = i;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  c u (.i(i), .o(o));
endmodule
