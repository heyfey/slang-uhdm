module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    int r;
    r = '1;
    return r[7:0] & m;
  endfunction
  assign y = f(8'h5);
endmodule
