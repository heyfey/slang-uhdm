module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [1:0][3:0] m;
    m = '0;
    m[0][off] = 1'b1;
    return m;
  endfunction
  assign y = f(a);
endmodule
