module top(output logic b);
  if (type(int) == type(logic [31:0])) begin : g
    assign b = 1;
  end else begin : h
    assign b = 0;
  end
endmodule
