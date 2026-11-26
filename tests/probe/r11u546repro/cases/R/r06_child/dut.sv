module child(input logic signed [12:0] e, input logic [2:0] sel, output logic o);
  function automatic int unsigned eb(input logic [2:0] fmt); return fmt[0] ? 11 : 8; endfunction
  assign o = e >= eb(sel);
endmodule
module dut(input logic signed [12:0] e, input logic [2:0] sel, output logic o);
  child c(.e(e), .sel(sel), .o(o));
endmodule
