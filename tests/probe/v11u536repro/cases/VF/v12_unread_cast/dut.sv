module top(input logic [7:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [7:0] x);
    localparam int A = 4;
    logic [3:0] r;
    r = 4'(x);
    return r;
  endfunction
  assign y = f(a);
endmodule
