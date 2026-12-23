package pk;
  parameter int K = 3;
  function automatic int inc(int v);
    return v + 1;
  endfunction
endpackage
module top(input logic [7:0] d, output logic [7:0] q, output logic [7:0] r);
  always_comb begin
    import pk::*;
    q = d + K;
  end
  initial begin
    begin : inner
      import pk::inc;
      r = inc(4);
    end
  end
  for (genvar i = 0; i < 2; i++) begin : g
    logic [7:0] t;
    initial begin : gb
      import pk::K;
      t = K + i;
    end
  end
endmodule
