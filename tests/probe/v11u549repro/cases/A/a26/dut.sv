// concatenation Lhs holding a bit select
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    logic c;
    b = i;
    {c, b[3:0]} = '1;
    return b ^ {7'd0, c};
  endfunction
  assign y = f(s);
endmodule
