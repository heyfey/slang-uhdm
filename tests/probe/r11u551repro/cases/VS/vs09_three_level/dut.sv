// § pkgVarSelParamSpan551: three levels
package tp;
  localparam logic [1:0][1:0][1:0][3:0] T = {4'd1, 4'd2, 4'd3, 4'd4, 4'd5, 4'd6, 4'd7, 4'd8};
endpackage
module dut(output logic [7:0] o);
  localparam int unsigned K = tp::T[1][0][1];
  assign o = K;
endmodule
