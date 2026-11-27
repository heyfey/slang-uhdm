// § pkgVarSelParamSpan551: a localparam in a generate block
package tp;
  localparam logic [1:0][1:0][7:0] T = {8'd1, 8'd2, 8'd3, 8'd4};
endpackage
module dut(output logic [7:0] o);
  if (1) begin : g
    localparam int unsigned K = tp::T[0][0];
    assign o = K;
  end
endmodule
