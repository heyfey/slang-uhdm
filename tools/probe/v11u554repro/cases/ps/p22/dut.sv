// a package-parameter select as a function argument
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module dut (input logic [1:0] i, output logic [7:0] o);
  function automatic logic [7:0] inc(input logic [7:0] x);
    return x + 8'd1;
  endfunction
  assign o = inc(tbl::LUT[i]);
endmodule
