package pk;
  localparam logic [1:0][7:0] W = 16'h98f3;
  localparam logic [7:0] V = {4'h5, 4'ha};
  localparam logic [7:0] T [2] = '{8'h98, 8'hf3};
  function automatic logic [7:0] g(logic [7:0] b, logic [7:0] m);
    return b ^ m;
  endfunction
  function automatic logic [7:0] h(logic [7:0] b, logic [1:0][7:0] m);
    return b ^ m[0] ^ m[1];
  endfunction
endpackage
module dut import pk::*; (input logic [7:0] d, output logic [7:0] o);
  assign o = g(d, V);
endmodule
