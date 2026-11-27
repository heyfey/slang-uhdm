// § pkgVarSelParamSpan551: the select as a parameter override value
package tp;
  localparam logic [1:0][1:0][7:0] T = {8'd1, 8'd2, 8'd3, 8'd4};
  localparam logic [1:0][1:0][1:0][3:0] T3 = 32'h76543210;
endpackage
module sub #(parameter int P = 0) (output logic [7:0] o);
  assign o = P;
endmodule
module dut(output logic [7:0] o);
  sub #(.P(tp::T[0][1])) u (.o);
endmodule
