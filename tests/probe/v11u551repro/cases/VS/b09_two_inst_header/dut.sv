// § pkgVarSelParamSpan551: a header default select, two instances, one overridden
package tp;
  localparam logic [1:0][1:0][7:0] T = {8'd1, 8'd2, 8'd3, 8'd4};
  localparam logic [1:0][1:0][1:0][3:0] T3 = 32'h76543210;
endpackage
module sub #(parameter int P = tp::T[1][1]) (output logic [7:0] o);
  assign o = P;
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  sub u1 (.o(o1));
  sub #(.P(5)) u2 (.o(o2));
endmodule
