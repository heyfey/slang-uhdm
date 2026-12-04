// pass 571 SW: a constant part select written with a literal; the formal is never read.
module dut(input logic [2:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] be;
    be = '0;
    be[1:0] = 2'b11;
    return be;
  endfunction
  assign y = f(a);
endmodule
