// § pkgVarSelParamSpan551: an unpacked package table
package tp;
  localparam int U [2][3] = '{'{1, 2, 3}, '{4, 5, 6}};
endpackage
module dut(output logic [7:0] o);
  localparam int K = tp::U[1][2];
  assign o = K;
endmodule
