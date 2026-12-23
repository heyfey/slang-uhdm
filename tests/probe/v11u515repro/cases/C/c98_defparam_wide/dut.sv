module child(output logic [3:0] y);
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
  parameter P = f(3);
  assign y = P;
endmodule
module dut(output logic [3:0] y, output logic [3:0] z);
  child a(.y(y));
  child b(.y(z));
  defparam b.P = 8'hA7;
endmodule
