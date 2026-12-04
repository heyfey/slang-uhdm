// pass 571 SW: the select write is overwritten by a whole assignment before the return.
module dut(input logic [2:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] be;
    be = '0;
    be[off+:2] = 2'b11;
    be = 8'd7;
    return be;
  endfunction
  assign y = f(a);
endmodule
