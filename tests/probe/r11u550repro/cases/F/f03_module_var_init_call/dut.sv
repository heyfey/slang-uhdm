// r11u550 F/f03: a module variable (not a port) initialized by a call.
module dut(output logic [7:0] o);
  function automatic logic [7:0] inc(logic [7:0] a);
    return a + 8'd1;
  endfunction
  logic [7:0] v = inc(8'd4);
  assign o = v;
endmodule
