module top #(parameter int N = 8)(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(logic [7:0] x);
    localparam logic [$clog2(N)-1:0] Q = '1;
    logic [7:0] r;
    r = x ^ Q;
    return r;
  endfunction
  assign y = f(a);
endmodule
