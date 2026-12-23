module leaf (input logic i, output logic o);
  assign o = i;
endmodule
module leafv (input logic [3:0] i, output logic o);
  assign o = i[0];
endmodule
module dut (input logic [7:0] x, output logic [2:0] y, output logic [2:0] z);
  for (genvar g = 0; g < 3; g++) begin : gl
    for (genvar h = 0; h < 2; h++) begin : gh
      localparam int L = 3;
      leaf u (.i(x[L]), .o());
    end
    assign y[g] = 1'b0;
  end
endmodule
