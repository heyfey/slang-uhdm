module dut(input logic [7:0] e, input logic [2:0] sel, output logic [7:0] o);
  function automatic int unsigned eb(input logic [2:0] fmt); return fmt[0] ? 11 : 8; endfunction
  assign o = e + eb(sel);
endmodule
