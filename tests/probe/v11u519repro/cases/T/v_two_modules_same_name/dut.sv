module a(output logic [7:0] y);
  function automatic int f(input int x);
    return x + 1;
  endfunction
  localparam int P = f(3);
  assign y = 8'd1;
endmodule
module dut(output logic [7:0] y, z);
  function automatic byte f(input int x);
    return x + 2;
  endfunction
  localparam int P = f(3);
  a u(.y(y));
  assign z = 8'd2;
endmodule
