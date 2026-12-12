package pk;
  localparam logic [7:0] T [2] = '{8'h98, 8'hf3};
  localparam logic [1:0][7:0] W = {8'h98, 8'hf3};
  localparam logic [7:0] V = 8'h5a;
  function automatic logic [7:0] f(logic [7:0] b, logic [7:0] m [2]);
    return b ^ m[0] ^ m[1];
  endfunction
  function automatic logic [7:0] h(logic [7:0] b, logic [1:0][7:0] m);
    return b ^ m[0] ^ m[1];
  endfunction
endpackage
module sub import pk::*; (input logic [7:0] d, output logic [7:0] o);
  assign o = f(d, T);
endmodule
module dut (input logic [7:0] d, output logic [7:0] o, o2, o3);
  sub u1 (.d, .o);
  sub u2 (.d, .o(o2));
  sub u3 (.d, .o(o3));
endmodule
