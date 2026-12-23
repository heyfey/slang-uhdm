module dut #(parameter int P = 9) (input logic [2:0] sel, output logic o);
  function automatic int unsigned eb(input logic [2:0] fmt); return fmt[0] ? 11 : 8; endfunction
  assign o = P >= eb(sel);
endmodule
