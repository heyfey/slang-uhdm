module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (input logic [7:0] i, output logic o);
  typedef T tt_t;
  tt_t v;
  assign v = i;
  assign o = ^X;
endmodule
module dut (input logic [7:0] i, output logic o);
  c u (.i(i), .o(o));
endmodule
