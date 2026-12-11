module dut(inout wire p, q, input logic b, en);
  tranif1 t(p, q, b & en);
endmodule
