module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f;
    input logic [3:0] x;
    localparam int A = 2;
    logic [3:0] r;
    r = x + A;
    return r;
  endfunction
  assign y = f(a);
endmodule
