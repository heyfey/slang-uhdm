module dut(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] x);
    logic [3:0] t, u;
    t = x;
    t ^= 4'b0001;
    u = 4'd3;
    return t ^ u;
  endfunction
  assign y = f(a);
endmodule
