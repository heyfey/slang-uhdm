module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] be;
    f = 8'd9;
    be = '0;
    be[off] = 1'b1;
  endfunction
  assign y = f(a);
endmodule
