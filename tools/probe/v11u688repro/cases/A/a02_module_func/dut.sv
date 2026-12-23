package pk;
  localparam logic [7:0] T [2] = '{8'h98, 8'hf3};
  function automatic logic [7:0] f(logic [7:0] b, logic [7:0] m [2]);
    return b ^ m[0] ^ m[1];
  endfunction
endpackage
module dut import pk::*; (input logic [7:0] d, output logic [7:0] o);
  function automatic logic [7:0] loc(logic [7:0] b, logic [7:0] m [2]);
    return b ^ m[0] ^ m[1];
  endfunction
  assign o = loc(d, T);
endmodule
