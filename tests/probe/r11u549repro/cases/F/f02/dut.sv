// '1 to a constant part-select inside a function called with a runtime argument
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    b = i;
    b[3:1] = '1;
    return b;
  endfunction
  assign y = f(s);
endmodule
