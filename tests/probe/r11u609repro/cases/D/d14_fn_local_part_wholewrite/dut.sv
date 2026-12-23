module dut(input logic [7:0] a, input logic [3:0] b, output logic [7:0] o);
  function automatic logic [7:0] f(input logic [7:0] x, input logic [3:0] y);
    logic [7:0] p;
    p = x;
    p[3:0] = y;
    return p;
  endfunction
  assign o = f(a, b);
endmodule
