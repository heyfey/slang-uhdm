// pass 571 SW: `assign y = f(a)` with `a` a port; the function writes an
// indexed part select whose base is the formal, then returns the local.
module dut(input logic [2:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] be;
    be = '0;
    be[off+:2] = 2'b11;
    return be;
  endfunction
  assign y = f(a);
endmodule
