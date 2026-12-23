// § pkgVarSelParamSpan551: the select in a generate condition
package tp;
  localparam logic [1:0][1:0][7:0] T = {8'd1, 8'd2, 8'd3, 8'd4};
  localparam logic [1:0][1:0][1:0][3:0] T3 = 32'h76543210;
endpackage
module dut(output logic [7:0] o);
  if (tp::T[1][0] == 8'd3) begin : g
    assign o = 8'd1;
  end else begin : h
    assign o = 8'd2;
  end
endmodule
