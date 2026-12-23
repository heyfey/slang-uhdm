module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (input logic [7:0] i, output T q, output logic o);
  always_comb q = i;
  assign o = ^X;
endmodule
module dut (input logic [7:0] i, output logic [7:0] q, output logic o);
  c u (.i(i), .q(q), .o(o));
endmodule
