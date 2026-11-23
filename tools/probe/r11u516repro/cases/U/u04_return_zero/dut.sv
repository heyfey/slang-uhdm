module dut(input logic [7:0] a, output logic [5:0] y);
  function automatic logic [5:0] f(input logic [7:0] m);
    return '0;
  endfunction
  assign y = f(8'h5);
endmodule
