module sub(input logic [3:0] i, output logic o);
  assign o = ^i;
endmodule
module dut(input logic [15:0] v, output logic [1:0] y);
  localparam int W [2] = '{4, 4};
  for (genvar k = 0; k < 2; k++) begin : g
    sub u(.i(v[k*4 +: W[k]]), .o(y[k]));
  end
endmodule
