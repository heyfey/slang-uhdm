module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] be;
    be = '0;
    for (int i = 0; i < 2; i++) be[off+i] = 1'b1;
    return be;
  endfunction
  assign y = f(a);
endmodule
