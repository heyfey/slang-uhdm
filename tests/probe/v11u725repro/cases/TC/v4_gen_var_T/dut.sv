module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (input logic [7:0] i, output logic o);
  if (1) begin : g
    T v;
    assign v = i;
  end
  assign o = ^X;
endmodule
module dut (input logic [7:0] i, output logic o);
  c u (.i(i), .o(o));
endmodule
