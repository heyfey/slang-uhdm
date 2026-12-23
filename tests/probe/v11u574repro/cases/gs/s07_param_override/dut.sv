module sub #(parameter bit A = 0, parameter bit B = 1) ();
  if (A) begin : a
  end else begin
    if (B) begin : b
      logic w;
    end
  end
endmodule
module dut ();
  sub #(.B(1)) u1 ();
  sub #(.A(0), .B(1)) u2 ();
endmodule
