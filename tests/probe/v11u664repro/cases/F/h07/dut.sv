module dut(input logic a, output logic y);
  task t(input signed b, output logic c);
    c = b;
  endtask
  always_comb t(a, y);
endmodule
