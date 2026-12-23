module dut(input logic [7:0] a, input logic [3:0] b, output logic o);
  logic [7:0] p;
  function automatic logic f(input logic [3:0] x);
    logic r;
    p[3:0] = x;
    r = ^p;
    return r;
  endfunction
  assign o = f(b);
endmodule
