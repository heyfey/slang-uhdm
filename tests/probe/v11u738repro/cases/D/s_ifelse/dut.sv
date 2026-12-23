module leaf (input logic i, output logic o);
  assign o = i;
endmodule
module leafv (input logic [3:0] i, output logic o);
  assign o = i[0];
endmodule
module dut (input logic [7:0] x, output logic [2:0] y, output logic [2:0] z);
  if (0) begin : gi
    localparam int L = 2;
    leaf u (.i(x[L]), .o(y[0]));
  end else begin : ge
    localparam int L = 3;
    leaf u (.i(x[L]), .o(y[0]));
  end
endmodule
