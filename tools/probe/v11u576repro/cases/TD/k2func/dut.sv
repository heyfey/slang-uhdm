module dut (input logic [31:0] a, output logic [31:0] o);
  typedef logic [7:0] e_t;
  function automatic e_t [1:0][1:0] sw(e_t [1:0][1:0] x); return {x[0], x[1]}; endfunction
  assign o = sw(a);
endmodule
