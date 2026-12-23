package tk;
  typedef logic [7:0] e_t;
endpackage
module dut (input logic [31:0] a, output logic [31:0] o);
  function automatic tk::e_t [1:0][1:0] sw(tk::e_t [1:0][1:0] x); return {x[0], x[1]}; endfunction
  assign o = sw(a);
endmodule
