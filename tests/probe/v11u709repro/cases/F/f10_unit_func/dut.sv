function automatic int f(input int n);
  return 32'd11;
endfunction
module dut (output logic [31:0] s);
  parameter int P = f(1);
  assign s = P;
endmodule
