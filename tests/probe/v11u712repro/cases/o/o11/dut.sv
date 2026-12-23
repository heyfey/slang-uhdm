package t;
  localparam longint R = 5;
  function longint f(); f = R; endfunction
endpackage
module dut (output longint a);
  assign a = t::f();
endmodule
