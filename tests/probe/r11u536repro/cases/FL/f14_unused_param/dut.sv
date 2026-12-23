module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] x);
    localparam int A = 3;
    logic [3:0] t;
    t = x;
    return t;
  endfunction
  assign y = f(a);
endmodule
