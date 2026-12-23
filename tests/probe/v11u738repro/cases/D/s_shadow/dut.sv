module leaf (input logic i, output logic o);
  assign o = i;
endmodule
module leafv (input logic [3:0] i, output logic o);
  assign o = i[0];
endmodule
module dut (input logic [7:0] x, output logic [2:0] y, output logic [2:0] z);
  localparam int L = 5;
  for (genvar g = 0; g < 3; g++) begin : gl
    localparam int L = 3;
    leaf u (.i(x[L]), .o(y[g]));
  end
endmodule
