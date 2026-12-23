module dut(input logic [7:0] a, output logic [9:0] y);
  function automatic logic [9:0] f(input int m);
    logic [9:0] r = '1;
    r[0] = 1'b0;
    return r;
  endfunction
  localparam logic [9:0] P = f(1);
  assign y = P;
endmodule
