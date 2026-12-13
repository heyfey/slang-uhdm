package pk;
  function automatic int unsigned f(input int unsigned n);
    if (n > 1) return n;
    return 32'd1;
  endfunction
endpackage
module dut (output logic [31:0] s [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam int unsigned L = pk::f(i);
    assign s[i] = L;
  end
endmodule
