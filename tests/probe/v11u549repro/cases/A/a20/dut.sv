// if with a constant-true condition after a whole write of a constant (the run reaches it)
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    b = 8'd5;
    if (b == 8'd5) b = '1;
    return b & i;
  endfunction
  assign y = f(s);
endmodule
