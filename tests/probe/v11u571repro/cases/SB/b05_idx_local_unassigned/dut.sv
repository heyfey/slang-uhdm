module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] be;
    logic [2:0] j;
    be = '0;
    be[j] = 1'b1;
    return 8'd5;
  endfunction
  assign y = f(a);
endmodule
