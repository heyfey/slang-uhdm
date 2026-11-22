module top #(parameter logic [3:0] A = 4'h3, B = 4'hc)();
  if ({A, B}[4]) begin : g
    logic x;
  end
endmodule
