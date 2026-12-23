module c(output logic [7:0] y);
  function automatic int f(input int x);
    return x * 2;
  endfunction
  parameter int P = f(3);
  assign y = 8'd1;
endmodule
module dut(output logic [7:0] y);
  function automatic int g(input int x);
    return x + 4;
  endfunction
  c u(.y(y));
  defparam u.P = g(1);
endmodule
