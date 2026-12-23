module dut(input logic a, output logic y);
  task automatic t(ref signed b);
    b = 1'b0;
  endtask
endmodule
