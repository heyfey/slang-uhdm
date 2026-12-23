module sub #(parameter int L = 4) ();
  if (L == 3) begin : a
  end else begin
    if (1) begin : b
      localparam int P = 2 ** L;
      logic [P-1:0] w;
    end
  end
endmodule
module dut ();
  sub #(.L(2)) u1 ();
  sub u2 ();
endmodule
