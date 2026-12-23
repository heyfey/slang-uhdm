package pk; parameter logic [7:0] R = 8'(4'h3);
  function automatic logic f(logic [7:0] v); case (v) R: return 1; default: return 0; endcase endfunction
endpackage
module dut import pk::*; (input logic clk, input logic [7:0] a, output logic o);
  assign o = f(a);
endmodule
