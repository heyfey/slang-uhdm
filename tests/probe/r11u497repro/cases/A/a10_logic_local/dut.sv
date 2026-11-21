module dut(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] x);
    logic [3:0] m;
    m = 4'd2;
    return m ^ x;
  endfunction
  assign y = f(a);
endmodule
