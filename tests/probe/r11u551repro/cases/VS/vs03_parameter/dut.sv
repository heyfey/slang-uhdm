// § pkgVarSelParamSpan551: a header parameter
package tp;
  localparam logic [1:0][1:0][7:0] T = {8'd1, 8'd2, 8'd3, 8'd4};
endpackage
module dut #(parameter int unsigned K = tp::T[0][1]) (output logic [7:0] o);
  assign o = K;
endmodule
