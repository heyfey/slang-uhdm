// fill into a module-level variable (whole) and its bit (select) from the function
module dut(input logic [7:0] s, output logic [7:0] y);
  logic [7:0] m;
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    b = '1;
    b[0] = '0;
    return b & i;
  endfunction
  assign y = f(s);
endmodule
