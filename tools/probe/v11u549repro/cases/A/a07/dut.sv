// 'x / 'z fills into a select and a whole variable
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    b = 'x;
    b[3:0] = 'z;
    return b;
  endfunction
  assign y = f(s);
endmodule
