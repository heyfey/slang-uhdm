module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic bit signed [5:0] f(input logic [7:0] x);
    f = 0;
    for (int i = 0; i < 8; i++)
      if (x[i]) f = f + 1;
  endfunction
  localparam int P = f(8'hA5);
  assign y = f(a) + P;
endmodule
