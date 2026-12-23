package pk;
  function automatic int f(input int n);
    if (n > 1) return n;
    return 32'd5;
  endfunction
endpackage
module m (output logic [31:0] s [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam int P = pk::f(i);
    assign s[i] = P;
  end
endmodule
module dut (output logic [31:0] s [3]);
  m u (.s);
endmodule
