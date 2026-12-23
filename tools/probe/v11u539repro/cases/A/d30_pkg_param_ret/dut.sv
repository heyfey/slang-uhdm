// return of a package parameter holding a sized decimal
package p;
  localparam logic [7:0] K = 8'd9;
endpackage
module dut (output [31:0] y);
  function logic [7:0] f(input [7:0] d);
    return p::K;
  endfunction
  assign y = f(1);
endmodule
