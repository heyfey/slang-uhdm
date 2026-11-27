// § pkgVarSelParamSpan551: the indices are localparams
package tp;
  localparam logic [1:0][1:0][7:0] T = {8'd1, 8'd2, 8'd3, 8'd4};
  localparam logic [1:0][1:0][1:0][3:0] T3 = 32'h76543210;
endpackage
module dut(output logic [7:0] o);
  localparam int A = 1;
  localparam int B = 0;
  localparam int unsigned K = tp::T[A][B];
  assign o = K;
endmodule
