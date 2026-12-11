module top #(parameter type T = logic [11:0]) (output logic b);
  if (type(T) == type(int)) begin : g
    assign b = 1;
  end else begin : h
    assign b = 0;
  end
endmodule
