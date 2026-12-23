// a select inside a function body return
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module dut (input logic [1:0] sel, output logic [7:0] o);
  function automatic logic [7:0] rd(input logic [1:0] x);
    return tbl::LUT[x];
  endfunction
  assign o = rd(sel);
endmodule
