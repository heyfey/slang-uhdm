// § pkgVarSelParamSpan551: control: one level (a bit_select)
package tp;
  localparam logic [1:0][1:0][7:0] T = {8'd1, 8'd2, 8'd3, 8'd4};
endpackage
module dut(output logic [15:0] o);
  localparam logic [15:0] K = tp::T[1];
  assign o = K;
endmodule
