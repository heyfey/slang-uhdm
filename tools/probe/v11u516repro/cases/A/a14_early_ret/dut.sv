module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    logic [7:0] r;
    if (m == 8'h5) return 8'h1;
    r = '1;
    return r;
  endfunction
  assign y = f(8'h5);
endmodule
