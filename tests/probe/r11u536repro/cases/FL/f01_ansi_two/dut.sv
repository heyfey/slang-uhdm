module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] x);
    localparam int A = $clog2(4 + 1);
    localparam int B = 2;
    logic [A-1:0] t;
    t = x[A-1:0];
    return x + B + t;
  endfunction
  assign y = f(a);
endmodule
