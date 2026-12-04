module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off, input logic en);
    logic [7:0] be;
    be = '0;
    if (en) be[off] = 1'b1;
    return be;
  endfunction
  assign y = f(a, 1'b0);
endmodule
