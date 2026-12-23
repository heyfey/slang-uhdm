module dut(output logic [11:0] y1);
  localparam int W = 12;
  function automatic bit [W:1] f(int n);
    bit [W:1] l;
    l = '0;
    return l;
  endfunction
  assign y1 = f(1);
endmodule
