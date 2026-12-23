module dut(input logic b, output logic y);
  task t;
    input signed b;
    output o;
    o = b;
  endtask
  always_comb t(b, y);
endmodule
