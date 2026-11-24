module dut(input [31:0] x, output [31:0] q);
  function automatic [31:0] pow;
    input [31:0] base;
    input [31:0] exp;
    begin
      if (exp > 0)
        pow = base * pow(base, exp - 1);
      else
        pow = 1;
    end
  endfunction
  assign q = pow(x, 3);
endmodule
