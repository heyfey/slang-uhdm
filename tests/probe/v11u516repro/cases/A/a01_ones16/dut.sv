module dut(input logic [7:0] a, output logic [15:0] y);
  function automatic logic [15:0] f(input logic [7:0] m);
    logic [15:0] r = '1;
    r = r ^ m;
    return r;
  endfunction
  assign y = f(8'h5);
endmodule
