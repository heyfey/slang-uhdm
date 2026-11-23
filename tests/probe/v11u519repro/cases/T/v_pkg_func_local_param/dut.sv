package p;
  function automatic int f(input int x);
    int t;
    t = x << 1;
    return t;
  endfunction
endpackage
module dut(output logic [7:0] y);
  localparam int P = p::f(5);
  if (P > 0) begin : g
    assign y = 8'd1;
  end
endmodule
