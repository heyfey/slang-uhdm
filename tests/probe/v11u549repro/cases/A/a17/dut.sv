// function nested inside another function's call on a continuous assignment
module dut(input logic [2:0] o, output logic [7:0] y);
  function automatic logic [7:0] g(input logic [7:0] v);
    logic [7:0] c;
    c = v;
    c[7:4] = '0;
    return c;
  endfunction
  function automatic logic [7:0] f(input logic [2:0] i);
    logic [7:0] b;
    b = '1;
    b[i] = '0;
    return b;
  endfunction
  assign y = g(f(o));
endmodule
