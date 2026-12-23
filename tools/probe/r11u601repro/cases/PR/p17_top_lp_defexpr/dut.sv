module dut(output logic [2:0][3:0] y1);
  localparam int M = 3 * 1;
  function automatic bit [M-1:0][3:0] f(int n);
    bit [M-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  localparam bit [M-1:0][3:0] P = f(1);
  assign y1 = P;
endmodule
