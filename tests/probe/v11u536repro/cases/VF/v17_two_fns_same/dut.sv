module top(input logic [3:0] a, output logic [3:0] y, z);
  function automatic logic [3:0] f(logic [3:0] x);
    localparam int A = 1;
    logic [3:0] r;
    r = x + A;
    return r;
  endfunction
  function automatic logic [3:0] g(logic [3:0] x);
    localparam int A = 2;
    logic [3:0] r;
    r = x - A;
    return r;
  endfunction
  assign y = f(a);
  assign z = g(a);
endmodule
