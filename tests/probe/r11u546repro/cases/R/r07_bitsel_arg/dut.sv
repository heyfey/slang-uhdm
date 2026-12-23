module dut(input logic signed [12:0] e, input logic [5:0] sel, output logic o);
  function automatic int unsigned eb(input logic [2:0] fmt); return fmt[0] ? 11 : 8; endfunction
  assign o = e >= eb(sel[2:0]);
endmodule
