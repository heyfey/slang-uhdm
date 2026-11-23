module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    logic [7:0] q [2];
    q[0] = '1;
    q[1] = m;
    return q[0] & q[1];
  endfunction
  assign y = f(8'h5);
endmodule
