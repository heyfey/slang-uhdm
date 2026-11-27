// § pkgVarSelParamSpan551: a long package name, the select spread over two lines
package cfg_table_pkg;
  localparam logic [1:0][1:0][7:0] TABLE = {8'd1, 8'd2, 8'd3, 8'd4};
endpackage
module dut(output logic [7:0] o);
  localparam int unsigned K = cfg_table_pkg::TABLE
                              [1][0];
  assign o = K;
endmodule
