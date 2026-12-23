// § pkgVarSelParamSpan551: a parameter port default and a localparam that selects it
package tp;
  localparam logic [1:0][1:0][7:0] T = {8'd1, 8'd2, 8'd3, 8'd4};
  localparam logic [1:0][1:0][1:0][3:0] T3 = 32'h76543210;
endpackage
module dut #(parameter logic [7:0] D = tp::T[0][0]) (output logic [7:0] o);
  localparam logic [7:0] K = D + tp::T[1][1];
  assign o = K;
endmodule
