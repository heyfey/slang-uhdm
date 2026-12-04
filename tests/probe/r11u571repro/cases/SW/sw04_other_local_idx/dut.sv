// pass 571 SW: a bit select of ANOTHER local indexed by the formal; a literal is returned.
module dut(input logic [2:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] t;
    t = '0;
    t[off] = 1'b1;
    return 8'd5;
  endfunction
  assign y = f(a);
endmodule
