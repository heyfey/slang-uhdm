// pass 571 SW: a constant bit select of another local written with the formal; a literal is returned.
module dut(input logic a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic b);
    logic [7:0] t;
    t = '0;
    t[0] = b;
    return 8'd5;
  endfunction
  assign y = f(a);
endmodule
