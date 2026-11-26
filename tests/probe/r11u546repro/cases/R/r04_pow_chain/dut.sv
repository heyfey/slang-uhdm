module dut(input logic signed [12:0] e, input logic [2:0] sel, output logic o);
  function automatic int unsigned eb(input logic [2:0] fmt); return fmt[0] ? 11 : 8; endfunction
  assign o = e >= 2**(eb(sel))-1;
endmodule
