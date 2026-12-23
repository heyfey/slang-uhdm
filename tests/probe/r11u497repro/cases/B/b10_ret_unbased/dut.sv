module dut(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] x);
    return '0;
  endfunction
  assign y = f(a);
endmodule
