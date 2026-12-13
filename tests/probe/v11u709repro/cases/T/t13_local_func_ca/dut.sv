module m #(parameter int N = 1) (output logic [31:0] s);
  function automatic int f(input int n);
    return 32'd5;
  endfunction
  localparam int P = f(N);
  assign s = P;
endmodule
module dut (output logic [31:0] s);
  m u (.s);
endmodule
