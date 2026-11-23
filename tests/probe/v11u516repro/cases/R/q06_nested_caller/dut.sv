module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] g(input logic [7:0] m);
    return '1;
  endfunction
  function automatic logic [7:0] f(input logic [7:0] m);
    return g(m) & m;
  endfunction
  assign y = f(8'h1);
endmodule
