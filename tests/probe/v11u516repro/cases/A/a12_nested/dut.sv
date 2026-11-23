module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] g(input logic [7:0] m);
    logic [7:0] t = '0;
    t = t | m;
    return t;
  endfunction
  function automatic logic [7:0] f(input logic [7:0] m);
    logic [7:0] r = '1;
    r = r & g(m);
    return r;
  endfunction
  assign y = f(8'h5);
endmodule
