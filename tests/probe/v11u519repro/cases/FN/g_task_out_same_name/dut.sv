module dut(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(input logic [3:0] x);
    logic [3:0] g;
    g = 4'd1;
    f = 4'd2;
    f = f + g + x;
  endfunction
  localparam logic [3:0] P = f(4'd3);
  assign y = f(a) + P;
endmodule
