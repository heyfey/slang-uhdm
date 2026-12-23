package pk;
  function automatic int unsigned f(input int unsigned n);
    if (n > 1) return n;
    return 32'd1;
  endfunction
endpackage
module dut #(parameter int N = 0) (output logic [31:0] s);
  if (N == 0) begin : g
    localparam int unsigned L = pk::f(N);
    assign s = L;
  end else begin : h
    assign s = '0;
  end
endmodule
