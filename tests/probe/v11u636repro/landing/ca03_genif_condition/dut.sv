package pk;
  parameter int A = 3;
  parameter int B = 5;
  localparam int L = 7;
  function automatic int f(input int x); return x + 1; endfunction
endpackage
module top(output logic [7:0] o);
  if ($clog2(pk::B) > 1) begin : g
    assign o = 8'd1;
  end else begin : h
    assign o = 8'd0;
  end
endmodule
