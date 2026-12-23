module dut(input logic [7:0] a, input logic [3:0] b, input logic k, output logic [7:0] o);
  function automatic logic [7:0] f(input logic [7:0] x, input logic [3:0] y, input logic kk);
    logic [7:0] p;
    p = x;
    p[kk*4 +: 4] = y;
    return p;
  endfunction
  assign o = f(a, b, k);
endmodule
