module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off, input logic [2:0] k);
    logic [7:0] be;
    be = '0;
    be[k+:2] = 2'b11;
    return be;
  endfunction
  assign y = f(a, 3'd2);
endmodule
