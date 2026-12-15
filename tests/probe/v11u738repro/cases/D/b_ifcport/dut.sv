interface ifc (input logic i);
  logic q;
  assign q = i;
endinterface
module dut (input logic [7:0] x, output logic o);
  for (genvar g = 0; g < 3; g++) begin : gl
    localparam int L = 3;
    ifc a (.i(x[L]));
  end
  assign o = 1'b0;
endmodule
