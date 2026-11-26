package pk;
  function automatic int g(int a);
    return a * 2;
  endfunction
endpackage
module dut (output logic [3:0][7:0] w);
  assign w = '{pk::g(1), pk::g(2), 8'd2, 8'd3};
endmodule
