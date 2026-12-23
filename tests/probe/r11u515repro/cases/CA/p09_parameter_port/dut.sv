module dut #(parameter P = f(3))(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
  assign y = P;
endmodule
