module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input int m);
    return '1;
  endfunction
  localparam logic [7:0] P = f(1);
  assign y = P ^ a;
endmodule
