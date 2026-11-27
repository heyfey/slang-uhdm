// 128-bit local
module dut (output logic [127:0] y);
  function automatic logic [127:0] f(logic [7:0] g);
    logic [127:0] d;
    d = '0;
    d[7:0] = g;
    return d;
  endfunction
  assign y = f(8'h5A);
endmodule
