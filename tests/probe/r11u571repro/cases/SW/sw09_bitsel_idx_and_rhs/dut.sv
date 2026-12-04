// pass 571 SW: index and value both read the formal; a literal is returned.
module dut(input logic [2:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] t;
    t = '0;
    t[off] = off[0];
    return 8'd5;
  endfunction
  assign y = f(a);
endmodule
