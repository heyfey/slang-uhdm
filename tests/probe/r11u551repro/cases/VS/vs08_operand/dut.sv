// § pkgVarSelParamSpan551: the select as an operand of the value
package tp;
  localparam logic [1:0][1:0][7:0] T = {8'd1, 8'd2, 8'd3, 8'd4};
endpackage
module dut(output logic [7:0] o);
  localparam int unsigned K = tp::T[1][0] + 1;
  assign o = K;
endmodule
