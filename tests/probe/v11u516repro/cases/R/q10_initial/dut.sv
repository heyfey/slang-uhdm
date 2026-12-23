module dut(output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    return '1;
  endfunction
  initial y = f(8'h1);
endmodule
