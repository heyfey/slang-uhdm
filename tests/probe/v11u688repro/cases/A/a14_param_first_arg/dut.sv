package pk;
  localparam logic [7:0] T [2] = '{8'h98, 8'hf3};
  function automatic logic [7:0] f(logic [7:0] m [2], logic [7:0] b);
    return b ^ m[0] ^ m[1];
  endfunction
endpackage
module dut import pk::*; (input logic [7:0] d, output logic [7:0] o);
  assign o = f(T, d);
endmodule
