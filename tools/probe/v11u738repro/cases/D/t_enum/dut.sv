module leaf (input logic i, output logic o);
  assign o = i;
endmodule
module leafv (input logic [3:0] i, output logic o);
  assign o = i[0];
endmodule
module dut (input logic [7:0] x, output logic [2:0] y, output logic [2:0] z);
  typedef enum logic [2:0] {E0, E3 = 3} e_t;
  for (genvar g = 0; g < 3; g++) begin : gl
    localparam e_t L = E3;
    leaf u (.i(x[L]), .o(y[g]));
  end
endmodule
