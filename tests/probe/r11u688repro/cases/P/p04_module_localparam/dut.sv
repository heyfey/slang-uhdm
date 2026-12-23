package pk;
  localparam logic [7:0] T [2] = '{8'h98, 8'hf3};
  localparam logic [7:0] V = 8'h5a;
  function automatic logic [7:0] f(logic [7:0] b, logic [7:0] m [2]);
    return b ^ m[0] ^ m[1];
  endfunction
  function automatic logic [7:0] g(logic [7:0] b, logic [7:0] m);
    return b ^ m;
  endfunction
endpackage
module dut import pk::*; (input logic [7:0] d, output logic [7:0] o);
  localparam logic [7:0] M [2] = '{8'h98, 8'hf3};
  assign o = f(d, M);
endmodule
