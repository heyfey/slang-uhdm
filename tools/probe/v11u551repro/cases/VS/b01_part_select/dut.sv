// § pkgVarSelParamSpan551: an element select then a part select of a package table
package tp;
  localparam logic [1:0][1:0][7:0] T = {8'd1, 8'd2, 8'd3, 8'd4};
  localparam logic [1:0][1:0][1:0][3:0] T3 = 32'h76543210;
endpackage
module dut(output logic [3:0] o);
  localparam logic [3:0] K = tp::T[1][0][3:0];
  assign o = K;
endmodule
