module dut(input logic [7:0] a, output logic [11:0] y);
  function automatic logic [11:0] f(input logic [7:0] m);
    logic [11:0] r;
    r = '0;
    r[3:0] = m[3:0];
    return r;
  endfunction
  assign y = f(8'h5);
endmodule
