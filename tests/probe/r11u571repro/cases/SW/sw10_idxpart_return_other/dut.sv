// pass 571 SW: an indexed part select with the formal base, then a local returned.
module dut(input logic [2:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] be, r;
    be = '0;
    r = 8'h0f;
    be[off+:2] = 2'b11;
    return r;
  endfunction
  assign y = f(a);
endmodule
