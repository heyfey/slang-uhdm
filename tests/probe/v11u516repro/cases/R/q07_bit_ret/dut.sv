module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic bit [7:0] f(input logic [7:0] m);
    return '1;
  endfunction
  assign y = f(8'h1);
endmodule
