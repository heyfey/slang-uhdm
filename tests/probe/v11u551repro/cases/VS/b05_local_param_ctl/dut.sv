// § pkgVarSelParamSpan551: control: a module-local table
module dut(output logic [7:0] o);
  localparam logic [1:0][1:0][7:0] L = {8'd1, 8'd2, 8'd3, 8'd4};
  localparam int unsigned K = L[1][0];
  assign o = K;
endmodule
