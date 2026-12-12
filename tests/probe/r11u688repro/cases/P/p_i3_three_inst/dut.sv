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
module leaf import pk::*; (input logic [7:0] a, output logic [7:0] y);
  assign y = f(a, T);
endmodule
module top import pk::*; (input logic [7:0] a, output logic [7:0] y [3]);
  leaf u0(.a(a), .y(y[0]));
  leaf u1(.a(a), .y(y[1]));
  leaf u2(.a(a), .y(y[2]));
endmodule
