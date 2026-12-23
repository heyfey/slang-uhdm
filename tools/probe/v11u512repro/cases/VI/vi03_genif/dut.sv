module top #(parameter bit P = 1, parameter bit Q = 0)();
  if (P <-> Q) begin : g
    logic x;
  end
  else begin : h
    logic y;
  end
endmodule
