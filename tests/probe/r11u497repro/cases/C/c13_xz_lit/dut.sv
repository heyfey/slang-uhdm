module dut(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] x);
    logic [3:0] t, u;
    t = 4'bx01x;
    u = 4'd3;
    return t ^ u ^ x;
  endfunction
  assign y = f(a);
endmodule
