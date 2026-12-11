module dut(input logic a, output logic y);
  task t(inout signed b);
    b = 1'b0;
  endtask
endmodule
