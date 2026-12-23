// pass 571 SW: a constant bit select written with the formal's value.
module dut(input logic [7:0] a, output logic [15:0] y);
  function automatic logic [1:0][7:0] f(input logic [7:0] s);
    logic [1:0][7:0] m;
    m = '0;
    m[0] = s;
    return m;
  endfunction
  assign y = f(a);
endmodule
